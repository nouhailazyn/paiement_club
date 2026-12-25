import 'package:material_ui/material_ui.dart';

const encre = Color(0xFF12372A);
const citron = Color(0xFFD7F25C);

ThemeData theme(Brightness b) {
  final clair = b == Brightness.light;
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: encre, brightness: b),
    scaffoldBackgroundColor:
        clair ? const Color(0xFFF3F6F4) : const Color(0xFF0E1512),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}
