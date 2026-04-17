import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData build() {
    const Color seed = Color(0xFF5E79FF);
    const Color bg = Color(0xFF0B1021);
    const Color surface = Color(0xFF151C35);
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
    ).copyWith(
      surface: surface,
      onSurface: Colors.white,
      primary: const Color(0xFF8DA2FF),
      onPrimary: const Color(0xFF0D1430),
    );
    return ThemeData(
      colorScheme: colorScheme,
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: bg,
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF131A33),
        foregroundColor: Colors.white,
      ),
      textTheme: Typography.whiteMountainView.apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      cardTheme: CardThemeData(
        color: surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFF232D52),
        selectedColor: const Color(0xFF8DA2FF),
        side: BorderSide.none,
        labelStyle: const TextStyle(color: Colors.white),
        secondaryLabelStyle: const TextStyle(color: Color(0xFF0D1430)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        labelStyle: const TextStyle(color: Colors.white70),
        hintStyle: const TextStyle(color: Colors.white54),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Color(0xFF131A33),
        indicatorColor: Color(0xFF3C4D8A),
      ),
    );
  }
}
