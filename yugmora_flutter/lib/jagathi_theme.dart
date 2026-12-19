// Serverpod's Flutter widgets still use this Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

abstract final class JagathiSpace {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

abstract final class JagathiRadius {
  static const double control = 12;
  static const double card = 16;
}

abstract final class JagathiBreakpoints {
  static const double tablet = 600;
  static const double desktop = 1024;
}

abstract final class JagathiTheme {
  static ThemeData build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final canvas = dark ? const Color(0xFF1C1815) : const Color(0xFFF8F5EF);
    final surface = dark ? const Color(0xFF27211D) : const Color(0xFFFFFFFF);
    final ink = dark ? const Color(0xFFF8F0E7) : const Color(0xFF231E1A);
    final muted = dark ? const Color(0xFFCEC0B1) : const Color(0xFF5F554C);
    final primary = dark ? const Color(0xFFE4B780) : const Color(0xFF623729);
    final outline = dark ? const Color(0xFFAA9886) : const Color(0xFF8B7D70);
    final outlineVariant = dark
        ? const Color(0xFF4B3E35)
        : const Color(0xFFDAD0C3);
    final focus = dark ? const Color(0xFF8AC8ED) : const Color(0xFF235C78);
    final colors =
        ColorScheme.fromSeed(
          seedColor: primary,
          brightness: brightness,
        ).copyWith(
          primary: primary,
          onPrimary: dark ? const Color(0xFF231E1A) : Colors.white,
          primaryContainer: dark
              ? const Color(0xFF423025)
              : const Color(0xFFF0E1D1),
          onPrimaryContainer: dark
              ? const Color(0xFFF1CC9E)
              : const Color(0xFF623729),
          secondary: focus,
          onSecondary: dark ? const Color(0xFF1C1815) : Colors.white,
          surface: surface,
          surfaceContainerLow: canvas,
          surfaceContainerHighest: dark
              ? const Color(0xFF322923)
              : const Color(0xFFEFE9DE),
          onSurface: ink,
          onSurfaceVariant: muted,
          outline: outline,
          outlineVariant: outlineVariant,
          error: dark ? const Color(0xFFFFC1B9) : const Color(0xFF842D2A),
          onError: dark ? const Color(0xFF492927) : Colors.white,
          errorContainer: dark
              ? const Color(0xFF492927)
              : const Color(0xFFFBE8E6),
          onErrorContainer: dark
              ? const Color(0xFFFFC1B9)
              : const Color(0xFF842D2A),
        );
    final base = ThemeData(
      colorScheme: colors,
      scaffoldBackgroundColor: canvas,
      fontFamily: 'Noto Sans',
      fontFamilyFallback: const ['Segoe UI', 'Roboto', 'sans-serif'],
    );
    final text = base.textTheme;
    return base.copyWith(
      focusColor: focus.withValues(alpha: 0.20),
      dividerColor: outlineVariant,
      textTheme: text.copyWith(
        headlineLarge: _editorial(text.headlineLarge!, 32, 40),
        headlineMedium: _editorial(text.headlineMedium!, 28, 36),
        titleLarge: text.titleLarge!.copyWith(fontSize: 22, height: 30 / 22),
        titleMedium: text.titleMedium!.copyWith(
          fontSize: 17,
          height: 24 / 17,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: text.bodyLarge!.copyWith(fontSize: 16, height: 1.5),
        bodyMedium: text.bodyMedium!.copyWith(fontSize: 14, height: 20 / 14),
      ),
      appBarTheme: AppBarThemeData(
        backgroundColor: canvas,
        foregroundColor: ink,
        scrolledUnderElevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: colors.primaryContainer,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: surface,
        indicatorColor: colors.primaryContainer,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(JagathiRadius.card),
          side: BorderSide(color: outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(JagathiRadius.control),
          ),
        ),
      ),
    );
  }

  static TextStyle _editorial(TextStyle style, double size, double lineHeight) {
    return style.copyWith(
      fontFamily: 'Lora',
      fontFamilyFallback: const ['Georgia', 'serif'],
      fontSize: size,
      height: lineHeight / size,
      fontWeight: FontWeight.w600,
    );
  }
}
