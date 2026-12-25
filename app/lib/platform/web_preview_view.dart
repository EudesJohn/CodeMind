import 'dart:js_interop';
import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;
import '../data/inert_preview.dart';

class LocalHtmlView extends StatelessWidget {
  const LocalHtmlView(this.source, {super.key});
  final String source;
  @override
  Widget build(BuildContext context) => HtmlElementView.fromTagName(
    key: ValueKey(source),
    tagName: 'iframe',
    onElementCreated: (element) {
      final frame = element as web.HTMLIFrameElement;
      frame.title = 'Aperçu HTML local';
      frame.style.border = 'none';
      frame.style.width = '100%';
      frame.style.height = '100%';
      frame.setAttribute('sandbox', '');
      // The policy precedes learner content. Sandbox disables scripts and
      // navigation privileges; CSP also blocks external images, CSS and frames.
      frame.srcdoc = inertPreviewHtml(source).toJS;
    },
  );
}
