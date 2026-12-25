{{flutter_js}}
{{flutter_build_config}}

_flutter.loader.load({
  config: {
    // Unknown glyphs must never trigger a request to an external font service.
    // Supported glyphs use the fonts bundled in pubspec.yaml. Unsupported
    // scripts may show missing glyphs, but do not disclose the reader's text.
    fontFallbackBaseUrl: new URL('assets/fonts/unsupported/', document.baseURI).href,
  },
});
