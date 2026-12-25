import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LocalHtmlView extends StatelessWidget {
  const LocalHtmlView(this.source, {super.key});
  final String source;
  @override
  Widget build(BuildContext context) =>
      defaultTargetPlatform == TargetPlatform.android
      ? AndroidView(
          key: ValueKey(source),
          viewType: 'dev.coderebuild.code_libre/preview',
          creationParams: {'html': source},
          creationParamsCodec: const StandardMessageCodec(),
        )
      : const Center(
          child: Text('Aperçu disponible sur Android et dans la version web.'),
        );
}
