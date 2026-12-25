package dev.coderebuild.code_libre

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.app.Activity
import java.io.ByteArrayOutputStream
import android.view.View
import android.webkit.WebResourceRequest
import android.webkit.WebView
import android.webkit.WebViewClient
import android.os.Handler
import android.os.Looper
import android.webkit.WebResourceResponse
import android.webkit.WebChromeClient
import android.webkit.PermissionRequest
import android.webkit.RenderProcessGoneDetail
import android.webkit.WebSettings
import io.flutter.FlutterInjector
import org.json.JSONArray
import org.json.JSONObject
import org.json.JSONTokener

class MainActivity : FlutterActivity() {
    private var localCodeRunner: LocalCodeRunner? = null
    private var backupResult: MethodChannel.Result? = null
    private var backupSource: String? = null
    private var backupIoActive = false
    private val exportRequest = 7041
    private val importRequest = 7042
    private val projectExportRequest = 7043
    private var projectExportResult: MethodChannel.Result? = null
    private var projectExportBytes: ByteArray? = null
    private var projectExportWriting = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val runnerChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "dev.coderebuild.code_libre/code_runner")
        localCodeRunner = LocalCodeRunner(this, runnerChannel)
        runnerChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "run" -> localCodeRunner?.run(call.arguments as? Map<*, *>, result)
                "cancel" -> {
                    localCodeRunner?.cancel((call.arguments as? Map<*, *>)?.get("id") as? String)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "dev.coderebuild.code_libre/originals")
            .setMethodCallHandler { call, result ->
                if (call.method != "open") {
                    result.notImplemented()
                } else {
                    val value = call.arguments as? String
                    try {
                        val uri = Uri.parse(value ?: "")
                        val host = uri.host ?: ""
                        require(value != null && !value.any { it.code <= 32 || it.code == 127 || it == '\\' })
                        require(uri.scheme == "https" && uri.userInfo == null && (uri.port == -1 || uri.port == 443))
                        require(host.contains('.') && !host.endsWith(".local") && !host.endsWith(".localhost"))
                        require(!host.matches(Regex("[0-9.:]+")))
                        startActivity(Intent(Intent.ACTION_VIEW, uri).addCategory(Intent.CATEGORY_BROWSABLE))
                        result.success(null)
                    } catch (_: Exception) {
                        result.error("ORIGINAL", "Impossible d’ouvrir cet original dans le navigateur.", null)
                    }
                }
            }
        val preferences = getSharedPreferences("learning", Context.MODE_PRIVATE)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "dev.coderebuild.code_libre/storage")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "read" -> result.success(preferences.getString("progress", null))
                    "write" -> {
                        val value = call.arguments as? String
                        if (value == null) {
                            result.error("INVALID", "Sauvegarde invalide", null)
                        } else {
                            Thread {
                                val saved = preferences.edit().putString("progress", value).commit()
                                runOnUiThread {
                                    if (saved) result.success(null)
                                    else result.error("STORAGE", "Échec de sauvegarde locale", null)
                                }
                            }.start()
                        }
                    }
                    else -> result.notImplemented()
                }
            }
        flutterEngine.platformViewsController.registry.registerViewFactory(
            "dev.coderebuild.code_libre/preview", HtmlPreviewFactory())
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "dev.coderebuild.code_libre/project_exports")
            .setMethodCallHandler { call, result ->
                if (call.method != "export") {
                    result.notImplemented()
                } else if (projectExportResult != null || backupResult != null) {
                    result.error("BUSY", "Une opération de fichier est déjà en cours.", null)
                } else {
                    val arguments = call.arguments as? Map<*, *>
                    val fileName = arguments?.get("fileName") as? String
                    val bytes = arguments?.get("bytes") as? ByteArray
                    if (fileName == null || !fileName.matches(Regex("[a-z0-9][a-z0-9_-]{0,119}\\.zip")) ||
                        bytes == null || bytes.isEmpty()) {
                        result.error("INVALID", "Fichiers du projet invalides.", null)
                    } else {
                        projectExportResult = result
                        projectExportBytes = bytes
                        try {
                            startActivityForResult(Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                                addCategory(Intent.CATEGORY_OPENABLE)
                                type = "application/zip"
                                putExtra(Intent.EXTRA_TITLE, fileName)
                            }, projectExportRequest)
                        } catch (_: Exception) {
                            finishProjectExport(result, errorCode = "PICKER", message = "Sélecteur de fichiers indisponible.")
                        }
                    }
                }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "dev.coderebuild.code_libre/backups")
            .setMethodCallHandler { call, result ->
                if (call.method != "export" && call.method != "import") {
                    result.notImplemented()
                } else if (backupResult != null || projectExportResult != null) {
                    result.error("BUSY", "Une opération de fichier est déjà en cours.", null)
                } else {
                    val source = call.arguments as? String
                    if (call.method == "export" && source == null) {
                        result.error("INVALID", "Sauvegarde absente.", null)
                    } else {
                        backupResult = result
                        backupSource = source
                        try {
                            val intent = if (call.method == "export") {
                                Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                                    addCategory(Intent.CATEGORY_OPENABLE)
                                    type = "application/json"
                                    putExtra(Intent.EXTRA_TITLE, "code-libre-sauvegarde.json")
                                }
                            } else {
                                Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                                    addCategory(Intent.CATEGORY_OPENABLE)
                                    type = "*/*"
                                }
                            }
                            startActivityForResult(intent, if (call.method == "export") exportRequest else importRequest)
                        } catch (_: Exception) {
                            finishBackup(result, errorCode = "PICKER", message = "Sélecteur de fichiers indisponible.")
                        }
                    }
                }
            }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode == projectExportRequest) {
            onProjectExportResult(resultCode, data)
            return
        }
        if (requestCode != exportRequest && requestCode != importRequest) {
            super.onActivityResult(requestCode, resultCode, data)
            return
        }
        val result = backupResult ?: return
        if (backupIoActive) return
        val source = backupSource
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            finishBackup(result, value = if (requestCode == exportRequest) false else null)
            return
        }
        backupIoActive = true
        Thread {
            try {
                val output: Any = if (requestCode == exportRequest) {
                    contentResolver.openOutputStream(uri, "wt")?.use { stream ->
                        stream.write((source ?: error("Sauvegarde absente")).toByteArray(Charsets.UTF_8))
                        stream.flush()
                    } ?: error("Fichier inaccessible")
                    true
                } else {
                    contentResolver.openInputStream(uri)?.use { stream ->
                        val bytes = ByteArrayOutputStream()
                        val buffer = ByteArray(8192)
                        while (true) {
                            val count = stream.read(buffer)
                            if (count < 0) break
                            if (bytes.size() + count > 16 * 1024 * 1024) error("Fichier trop volumineux")
                            bytes.write(buffer, 0, count)
                        }
                        bytes.toString("UTF-8")
                    } ?: error("Fichier inaccessible")
                }
                runOnUiThread { finishBackup(result, value = output) }
            } catch (_: Exception) {
                runOnUiThread { finishBackup(result, errorCode = "FILE", message = "Lecture ou écriture impossible.") }
            }
        }.start()
    }

    private fun finishBackup(result: MethodChannel.Result, value: Any? = null,
                             errorCode: String? = null, message: String? = null) {
        if (backupResult !== result) return
        backupResult = null
        backupSource = null
        backupIoActive = false
        if (errorCode == null) result.success(value)
        else result.error(errorCode, message, null)
    }

    private fun onProjectExportResult(resultCode: Int, data: Intent?) {
        val result = projectExportResult ?: return
        if (projectExportWriting) return
        if (resultCode == Activity.RESULT_CANCELED) {
            finishProjectExport(result, saved = false)
            return
        }
        val uri = data?.data
        val bytes = projectExportBytes
        if (resultCode != Activity.RESULT_OK || uri == null || bytes == null) {
            finishProjectExport(result, errorCode = "FILE", message = "Emplacement de fichier inaccessible.")
            return
        }
        projectExportWriting = true
        Thread {
            try {
                contentResolver.openOutputStream(uri, "wt")?.use { stream ->
                    stream.write(bytes)
                    stream.flush()
                } ?: error("Fichier inaccessible")
                // Completion is reported only after use has closed the stream.
                runOnUiThread { finishProjectExport(result, saved = true) }
            } catch (_: Exception) {
                runOnUiThread {
                    finishProjectExport(result, errorCode = "FILE", message = "Écriture du projet impossible.")
                }
            }
        }.start()
    }

    private fun finishProjectExport(result: MethodChannel.Result, saved: Boolean = false,
                                    errorCode: String? = null, message: String? = null) {
        if (projectExportResult !== result) return
        projectExportResult = null
        projectExportBytes = null
        projectExportWriting = false
        if (errorCode == null) result.success(saved)
        else result.error(errorCode, message, null)
    }

    override fun onDestroy() {
        projectExportResult?.let {
            finishProjectExport(it, errorCode = "FILE", message = "Export du projet interrompu.")
        }
        localCodeRunner?.dispose()
        localCodeRunner = null
        super.onDestroy()
    }
}

/** A separate, invisible WebView hosts trusted bytes; learner code runs only in
 * an opaque-origin sandboxed iframe's disposable Worker. No JavascriptInterface
 * is installed, and every URL is intercepted before it could reach the network. */
private class LocalCodeRunner(private val context: Context, private val channel: MethodChannel) {
    private val handler = Handler(Looper.getMainLooper())
    private val origin = "https://code-libre-runtime.invalid/"
    private val allowedAssets = setOf(
        "code_runner_android.html", "code_runner_android.js", "code_runner_frame.html",
        "code_runner_host.js", "code_runner_worker.js", "pyodide.js", "pyodide.asm.js",
        "pyodide.asm.wasm", "python_stdlib.zip", "pyodide-lock.json", "typescript.js",
        "sqlite3-1.0.0-cp312-cp312-pyodide_2024_0_wasm32.whl"
    )
    private var web: WebView? = null
    private var pending: MethodChannel.Result? = null
    private var currentId: String? = null
    private var watchdog: Runnable? = null
    private var poll: Runnable? = null

    fun run(arguments: Map<*, *>?, result: MethodChannel.Result) {
        if (pending != null) {
            result.error("BUSY", "Une exécution locale est déjà en cours. Arrête-la avant de recommencer.", null)
            return
        }
        val id = arguments?.get("id") as? String
        val source = arguments?.get("source") as? String
        val language = arguments?.get("language") as? String
        val timeout = ((arguments?.get("timeoutMs") as? Number)?.toInt() ?: 5000).coerceIn(100, 30000)
        if (id.isNullOrEmpty() || id.length > 128 || source.isNullOrBlank() || source.length > 131072 ||
            language !in setOf("python", "javascript", "typescript", "sqlite")) {
            result.error("INVALID", "Programme ou langage invalide pour le moteur local.", null)
            return
        }
        currentId = id
        pending = result
        val job = JSONObject().put("nonce", id).put("code", source)
            .put("language", language).put("timeoutMs", timeout)
        watchdog = Runnable { finish("timeout", "Le moteur local n’a pas répondu dans le délai prévu. Mets à jour Android System WebView et réessaie.") }
            .also { handler.postDelayed(it, 47000L + timeout) }
        try {
            web = WebView(context).apply {
                settings.javaScriptEnabled = true
                settings.allowFileAccess = false
                settings.allowContentAccess = false
                settings.domStorageEnabled = false
                settings.blockNetworkLoads = true
                settings.cacheMode = WebSettings.LOAD_NO_CACHE
                settings.mixedContentMode = WebSettings.MIXED_CONTENT_NEVER_ALLOW
                settings.javaScriptCanOpenWindowsAutomatically = false
                settings.setSupportMultipleWindows(false)
                settings.mediaPlaybackRequiresUserGesture = true
                webChromeClient = object : WebChromeClient() {
                    override fun onPermissionRequest(request: PermissionRequest) { request.deny() }
                }
                webViewClient = object : WebViewClient() {
                    private var started = false
                    override fun shouldOverrideUrlLoading(view: WebView, request: WebResourceRequest) = true
                    override fun shouldInterceptRequest(view: WebView, request: WebResourceRequest): WebResourceResponse = asset(request)
                    override fun onPageFinished(view: WebView, url: String) {
                        if (started || currentId != id || url != origin + "code_runner_android.html") return
                        started = true
                        view.evaluateJavascript("window.codeRunnerStart($job);", null)
                        schedulePoll(view, id)
                    }
                    override fun onRenderProcessGone(view: WebView, detail: RenderProcessGoneDetail): Boolean {
                        if (currentId == id && web === view) {
                            finish("error", "Le moteur WebView s’est arrêté. Réduis la taille du programme et réessaie.")
                        }
                        return true
                    }
                }
                loadUrl(origin + "code_runner_android.html")
            }
            channel.invokeMethod("phase", mapOf("id" to id, "phase" to "loading"))
        } catch (_: Exception) {
            finish("error", "Impossible de démarrer Android System WebView. Mets-le à jour et réessaie.")
        }
    }

    private fun asset(request: WebResourceRequest): WebResourceResponse {
        val uri = request.url
        val name = uri.path?.removePrefix("/") ?: ""
        if (request.method != "GET" || uri.scheme != "https" || uri.host != "code-libre-runtime.invalid" ||
            uri.port != -1 || uri.encodedQuery != null || uri.encodedFragment != null ||
            uri.userInfo != null || name !in allowedAssets || uri.encodedPath != "/$name") {
            return WebResourceResponse("text/plain", "UTF-8", 403, "Forbidden", emptyMap(),
                "Accès désactivé".byteInputStream())
        }
        return try {
            val key = FlutterInjector.instance().flutterLoader().getLookupKeyForAsset("assets/runtime/$name")
            val mime = when {
                name.endsWith(".html") -> "text/html"
                name.endsWith(".js") -> "text/javascript"
                name.endsWith(".json") -> "application/json"
                name.endsWith(".wasm") -> "application/wasm"
                else -> "application/octet-stream"
            }
            WebResourceResponse(mime, if (mime.startsWith("text/") || mime == "application/json") "UTF-8" else null,
                200, "OK", mapOf("Cache-Control" to "no-store", "X-Content-Type-Options" to "nosniff"),
                context.assets.open(key))
        } catch (_: Exception) {
            WebResourceResponse("text/plain", "UTF-8", 404, "Not Found", emptyMap(),
                "Asset runtime absent".byteInputStream())
        }
    }

    private fun schedulePoll(view: WebView, id: String) {
        val task = object : Runnable {
            override fun run() {
                if (currentId != id || web !== view) return
                view.evaluateJavascript("JSON.stringify(window.codeRunnerPoll ? window.codeRunnerPoll() : [])") { encoded ->
                    if (currentId != id) return@evaluateJavascript
                    try {
                        val decoded = JSONTokener(encoded).nextValue() as? String ?: "[]"
                        val events = JSONArray(decoded)
                        for (index in 0 until events.length()) {
                            val event = events.getJSONObject(index)
                            if (event.optString("nonce") != id) continue
                            if (event.optString("type") == "phase") {
                                channel.invokeMethod("phase", mapOf("id" to id, "phase" to event.optString("phase")))
                            } else if (event.optString("type") == "result") {
                                finish(event.optString("status", "error"), event.optString("error"),
                                    event.optString("stdout"), event.optString("stderr"))
                                break
                            }
                        }
                    } catch (_: Exception) {
                        finish("error", "Réponse illisible du moteur local.")
                    }
                    if (currentId == id) handler.postDelayed(this, 50L)
                }
            }
        }
        poll = task
        handler.post(task)
    }

    fun cancel(id: String?) {
        if (id != null && currentId == id) finish("cancelled", "Exécution arrêtée.")
    }

    private fun finish(status: String, error: String, stdout: String = "", stderr: String = "") {
        val result = pending ?: return
        pending = null
        currentId = null
        watchdog?.let { handler.removeCallbacks(it) }
        poll?.let { handler.removeCallbacks(it) }
        watchdog = null
        poll = null
        val instance = web
        web = null
        instance?.stopLoading()
        instance?.destroy()
        result.success(mapOf("status" to status, "error" to error.take(32768),
            "stdout" to stdout.take(32768), "stderr" to stderr.take(32768)))
    }

    fun dispose() { if (pending != null) finish("cancelled", "Exécution arrêtée.") }
}

private class HtmlPreviewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val source = (args as? Map<*, *>)?.get("html") as? String ?: ""
        return object : PlatformView {
            private val web = WebView(context).apply {
                settings.javaScriptEnabled = false
                settings.allowFileAccess = false
                settings.allowContentAccess = false
                settings.blockNetworkLoads = true
                webViewClient = object : WebViewClient() {
                    override fun shouldOverrideUrlLoading(view: WebView, request: WebResourceRequest) = true
                }
                loadDataWithBaseURL(null, source, "text/html", "UTF-8", null)
            }
            override fun getView(): View = web
            override fun dispose() { web.destroy() }
        }
    }
}
