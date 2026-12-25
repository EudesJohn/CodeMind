import 'code_runner_types.dart';
import 'native_code_runner.dart'
    if (dart.library.js_interop) 'web_code_runner.dart'
    as platform;

export 'code_runner_types.dart';

CodeRunner createCodeRunner() => platform.createPlatformCodeRunner();
