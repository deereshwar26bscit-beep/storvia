import 'package:flutter/material.dart';

/// Material 3 color palette and typography for Storiva (Culture & Heritage).
class StorivaTheme {
  StorivaTheme._();

  static const Color terracotta = Color(0xFF9E3B24);
  static const Color antiqueGold = Color(0xFFD4AF37);
  static const Color deepMaroon = Color(0xFF2B1215);
  static const Color heritageIndigo = Color(0xFF243B55);
  static const Color warmParchment = Color(0xFFFBF7F0);
  static const Color sandstone = Color(0xFFE8D8C3);
  static const Color obsidianEspresso = Color(0xFF181210);
  static const Color warmIvory = Color(0xFFF8F1E4);

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      brightness: Brightness.light,
      primary: terracotta,
      secondary: antiqueGold,
      tertiary: heritageIndigo,
      surface: warmParchment,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: warmParchment,
      appBarTheme: const AppBarTheme(
        backgroundColor: warmParchment,
        foregroundColor: deepMaroon,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: sandstone.withValues(alpha: 0.7)),
        ),
      ),
    );
  }

  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      brightness: Brightness.dark,
      primary: const Color(0xFFE07A5F),
      secondary: antiqueGold,
      tertiary: const Color(0xFF7FA3C7),
      surface: obsidianEspresso,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: obsidianEspresso,
      appBarTheme: const AppBarTheme(
        backgroundColor: obsidianEspresso,
        foregroundColor: warmIvory,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF241B18),
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: antiqueGold.withValues(alpha: 0.2)),
        ),
      ),
    );
  }
}
