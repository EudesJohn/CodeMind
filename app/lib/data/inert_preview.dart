import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html;

/// Presentation copy only; learner source stays unchanged in the editor.
String inertPreviewHtml(String source) {
  final document = html.parse(source);
  for (final element in document.querySelectorAll('a, area, base, meta')) {
    if (element.localName == 'base' ||
        (element.localName == 'meta' &&
            element.attributes['http-equiv']?.toLowerCase() == 'refresh')) {
      element.remove();
    } else {
      element.attributes.remove('href');
      element.attributes.remove('xlink:href');
    }
  }
  final policy = dom.Element.tag('meta')
    ..attributes.addAll({
      'http-equiv': 'Content-Security-Policy',
      'content':
          "default-src 'none'; style-src 'unsafe-inline'; img-src data:; form-action 'none'; base-uri 'none'",
    });
  document.head!.nodes.insert(0, policy);
  return document.outerHtml;
}
