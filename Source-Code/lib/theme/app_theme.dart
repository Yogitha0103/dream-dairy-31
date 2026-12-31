import 'package:material_ui/material_ui.dart';

/// Material 3 theme for Dream Dairy using pastel purple, lavender, white, and cream.
abstract final class AppTheme {
  // Core pastel palette
  static const Color pastelPurple = Color(0xFF9B7EDE);
  static const Color deepLavender = Color(0xFF6E54A3);
  static const Color lavender = Color(0xFFE6DDF7);
  static const Color softLavender = Color(0xFFF3EEFC);
  static const Color cream = Color(0xFFFFFBF2);
  static const Color warmCream = Color(0xFFF7F1E5);
  static const Color pureWhite = Color(0xFFFFFFFF);

  // Dark mode palette (soft twilight purples)
  static const Color darkBg = Color(0xFF171321);
  static const Color darkSurface = Color(0xFF221C30);
  static const Color darkSurfaceHigh = Color(0xFF2C243D);
  static const Color darkLavender = Color(0xFFCBB8F5);

  static ThemeData get light {
    const colorScheme = ColorScheme.light(
      primary: deepLavender,
      onPrimary: pureWhite,
      primaryContainer: lavender,
      onPrimaryContainer: Color(0xFF2B1D4A),
      secondary: pastelPurple,
      onSecondary: pureWhite,
      secondaryContainer: softLavender,
      onSecondaryContainer: Color(0xFF342459),
      surface: cream,
      onSurface: Color(0xFF2A2238),
      surfaceContainerLowest: pureWhite,
      surfaceContainerLow: Color(0xFFFBF7FF),
      surfaceContainer: warmCream,
      surfaceContainerHigh: lavender,
      outline: Color(0xFFD5CBE8),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: cream,
      textTheme: _buildTextTheme(const Color(0xFF2A2238), const Color(0xFF665A7C)),
      appBarTheme: const AppBarTheme(
        backgroundColor: cream,
        foregroundColor: Color(0xFF2A2238),
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: pureWhite,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFFECE4F8), width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: pureWhite,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFFE0D6F2)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFFE0D6F2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: deepLavender, width: 1.6),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: pureWhite,
        indicatorColor: lavender,
        height: 74,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? deepLavender : const Color(0xFF6F6386),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? deepLavender : const Color(0xFF6F6386),
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: deepLavender,
          foregroundColor: pureWhite,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: softLavender,
        selectedColor: lavender,
        side: const BorderSide(color: Color(0xFFE0D6F2)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        labelStyle: const TextStyle(color: Color(0xFF342459), fontWeight: FontWeight.w500),
      ),
    );
  }

  static ThemeData get dark {
    const colorScheme = ColorScheme.dark(
      primary: darkLavender,
      onPrimary: Color(0xFF221638),
      primaryContainer: Color(0xFF3D2E5E),
      onPrimaryContainer: lavender,
      secondary: pastelPurple,
      onSecondary: pureWhite,
      secondaryContainer: darkSurfaceHigh,
      onSecondaryContainer: Color(0xFFE9E0FB),
      surface: darkBg,
      onSurface: Color(0xFFF3EEFC),
      surfaceContainerLowest: Color(0xFF120E1B),
      surfaceContainerLow: darkSurface,
      surfaceContainer: darkSurface,
      surfaceContainerHigh: darkSurfaceHigh,
      outline: Color(0xFF433859),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: darkBg,
      textTheme: _buildTextTheme(const Color(0xFFF3EEFC), const Color(0xFFB9AECB)),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBg,
        foregroundColor: Color(0xFFF3EEFC),
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFF332B47), width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFF3E3456)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFF3E3456)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: darkLavender, width: 1.6),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: darkSurface,
        indicatorColor: const Color(0xFF3D2E5E),
        height: 74,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? darkLavender : const Color(0xFFA79BBC),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? darkLavender : const Color(0xFFA79BBC),
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: darkLavender,
          foregroundColor: const Color(0xFF221638),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: darkSurfaceHigh,
        selectedColor: const Color(0xFF4B3A73),
        side: const BorderSide(color: Color(0xFF433859)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        labelStyle: const TextStyle(color: Color(0xFFE9E0FB), fontWeight: FontWeight.w500),
      ),
    );
  }

  static TextTheme _buildTextTheme(Color primary, Color muted) {
    return TextTheme(
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: primary,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: primary,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: primary,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        height: 1.5,
        color: primary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.45,
        color: muted,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: muted,
      ),
    );
  }
}
