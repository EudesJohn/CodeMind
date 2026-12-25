import 'package:flutter/material.dart';

const background = Color(0xFF222624);
const surface = Color(0xFF2B2F2D);
const outline = Color(0xFF414643);
const muted = Color(0xFFABB2AC);
const green = Color(0xFF00B681);
const controlOutline = Color(0xFF7D8C82);

ThemeData learningTheme(int accent) => ThemeData(
  brightness: Brightness.dark,
  visualDensity: VisualDensity.standard,
  materialTapTargetSize: MaterialTapTargetSize.padded,
  fontFamilyFallback: const [
    'NotoSans',
    'NotoSansSymbols',
    'NotoSansSymbols2',
    'NotoEmoji',
    'NotoSansJP',
  ],
  scaffoldBackgroundColor: background,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Color(accent),
    brightness: Brightness.dark,
    primary: Color(accent),
    onPrimary: Color(accent).computeLuminance() > .179
        ? const Color(0xFF101A16)
        : Colors.white,
    surface: surface,
    onSurface: const Color(0xFFF4F7F4),
    onSurfaceVariant: muted,
    outline: controlOutline,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: background,
    surfaceTintColor: Colors.transparent,
    toolbarHeight: 64,
    titleTextStyle: TextStyle(
      fontSize: 20,
      height: 1.2,
      fontWeight: FontWeight.w700,
      color: Colors.white,
    ),
  ),
  textTheme: const TextTheme(
    headlineMedium: TextStyle(
      fontSize: 28,
      height: 1.2,
      fontWeight: FontWeight.w700,
      letterSpacing: -.4,
    ),
    headlineSmall: TextStyle(
      fontSize: 24,
      height: 1.25,
      fontWeight: FontWeight.w700,
    ),
    titleLarge: TextStyle(
      fontSize: 22,
      height: 1.3,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: TextStyle(
      fontSize: 17,
      height: 1.4,
      fontWeight: FontWeight.w600,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      height: 1.4,
      fontWeight: FontWeight.w700,
    ),
    bodyLarge: TextStyle(fontSize: 17, height: 1.6),
    bodyMedium: TextStyle(fontSize: 16, height: 1.5),
    bodySmall: TextStyle(fontSize: 14, height: 1.5),
    labelLarge: TextStyle(
      fontSize: 15,
      height: 1.3,
      fontWeight: FontWeight.w600,
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size(48, 52),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      foregroundColor: Color(accent).computeLuminance() > .179
          ? const Color(0xFF101A16)
          : Colors.white,
      backgroundColor: Color(accent),
      textStyle: const TextStyle(
        fontSize: 16,
        height: 1.3,
        fontWeight: FontWeight.w700,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      minimumSize: const Size(48, 52),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      textStyle: const TextStyle(
        fontSize: 16,
        height: 1.3,
        fontWeight: FontWeight.w600,
      ),
      side: const BorderSide(color: controlOutline),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      minimumSize: const Size(48, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      textStyle: const TextStyle(
        fontSize: 15,
        height: 1.3,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  iconButtonTheme: IconButtonThemeData(
    style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
  ),
  chipTheme: const ChipThemeData(
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    labelPadding: EdgeInsets.symmetric(horizontal: 4),
    side: BorderSide(color: controlOutline),
    labelStyle: TextStyle(fontSize: 15, height: 1.3),
  ),
  listTileTheme: const ListTileThemeData(
    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    minVerticalPadding: 12,
    minLeadingWidth: 24,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: background,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: controlOutline),
    ),
  ),
  dividerColor: outline,
);

class Panel extends StatelessWidget {
  const Panel({super.key, required this.child, this.onTap, this.padding = 20});
  final Widget child;
  final VoidCallback? onTap;
  final double padding;
  @override
  Widget build(BuildContext context) => Material(
    color: surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: outline),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: onTap == null ? 0 : 48),
        child: Padding(padding: EdgeInsets.all(padding), child: child),
      ),
    ),
  );
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.subtitle});
  final String text;
  final String? subtitle;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: Theme.of(context).textTheme.headlineMedium),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            style: const TextStyle(color: muted, fontSize: 16, height: 1.5),
          ),
        ],
      ],
    ),
  );
}

Future<bool> reportAction(
  BuildContext context,
  Future<void> Function() action,
) async {
  try {
    await action();
    return true;
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'La sauvegarde a échoué. Réessaie avant de quitter cet écran.',
          ),
        ),
      );
    }
    return false;
  }
}
