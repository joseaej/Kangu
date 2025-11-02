import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryAppColor = Color(0xFFF18721);
  static const Color secundayAppColor = Color.fromARGB(255, 245, 151, 63);
  static const Color deepBlueLogo = Color(0xFF2D3941);
  static const Color offWhiteLogo = Color(0xFFF8F6F1);
  static const Color darkBackground = Color(0xFF1A2025);
  static const Color pureWhite = Color(0xFFFFFFFF);



  static final _lightColorScheme = ColorScheme.light(
    primary: primaryAppColor,
    secondary: deepBlueLogo,
    surface: pureWhite,
    onPrimary: pureWhite,
    onSecondary: pureWhite,
    onSurface: deepBlueLogo,
    error: Colors.red.shade700,
    onError: pureWhite,
  );

  static final _darkColorScheme = ColorScheme.dark(
    primary: primaryAppColor,
    secondary: primaryAppColor,
    surface: deepBlueLogo,
    onPrimary: pureWhite,
    onSecondary: pureWhite,
    onSurface: offWhiteLogo,
    error: Colors.red.shade400,
    onError: pureWhite,
  );

  static final ThemeData lightTheme =
      ThemeData.from(
        colorScheme: _lightColorScheme,
        useMaterial3: true,
      ).copyWith(
        scaffoldBackgroundColor: _lightColorScheme.surface,
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: primaryAppColor,
          foregroundColor: _lightColorScheme.onPrimary,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        textTheme: _textTheme.apply(
          bodyColor: _lightColorScheme.onSurface,
          displayColor: _lightColorScheme.onSurface,
        ),
        elevatedButtonTheme: _elevatedButtonTheme(primaryAppColor, pureWhite),
        inputDecorationTheme: _inputDecorationTheme(
          fillColor: _lightColorScheme.surface,
          borderColor: primaryAppColor,
          hintColor: _lightColorScheme.onSurface.withValues(alpha: 0.5),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          color: _lightColorScheme.surface,
        ),
      );

  static final ThemeData darkTheme =
      ThemeData.from(
        colorScheme: _darkColorScheme,
        useMaterial3: true,
      ).copyWith(
        scaffoldBackgroundColor: _darkColorScheme.surface,
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: _darkColorScheme.surface,
          foregroundColor: _darkColorScheme.onSurface,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        textTheme: _textTheme.apply(
          bodyColor: _darkColorScheme.onSurface,
          displayColor: _darkColorScheme.onSurface,
        ),
        elevatedButtonTheme: _elevatedButtonTheme(primaryAppColor, pureWhite),
        inputDecorationTheme: _inputDecorationTheme(
          fillColor: _darkColorScheme.surface,
          borderColor: primaryAppColor,
          hintColor: _darkColorScheme.onSurface.withValues(alpha: 0.5),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          color: _darkColorScheme.surface,
        ),
      );

  static const _textTheme = TextTheme(
    displayLarge: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
    displayMedium: TextStyle(
      fontFamily: 'Poppins',
      fontWeight: FontWeight.bold,
    ),
    displaySmall: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
    headlineLarge: TextStyle(
      fontFamily: 'Poppins',
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: TextStyle(
      fontFamily: 'Poppins',
      fontWeight: FontWeight.bold,
    ),
    headlineSmall: TextStyle(
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
    titleMedium: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),

    bodyLarge: TextStyle(fontFamily: 'Inter', fontSize: 16),
    bodyMedium: TextStyle(fontFamily: 'Inter', fontSize: 14),
    bodySmall: TextStyle(fontFamily: 'Inter', fontSize: 12),

    labelLarge: TextStyle(
      fontFamily: 'Poppins',
      fontWeight: FontWeight.bold,
      fontSize: 16,
    ),
  );

  static ElevatedButtonThemeData _elevatedButtonTheme(
    Color background,
    Color foreground,
  ) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  static InputDecorationTheme _inputDecorationTheme({
    required Color fillColor,
    required Color borderColor,
    required Color hintColor,
  }) {
    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      hintStyle: TextStyle(color: hintColor),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: BorderSide(color: fillColor, width: 1.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: BorderSide(color: borderColor, width: 2.0),
      ),
    );
  }
}
