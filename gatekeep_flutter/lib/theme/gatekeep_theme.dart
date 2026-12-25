// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens and theme for the Gatekeep security command center.
class GatekeepColors {
  GatekeepColors._();

  static const Color bg = Color(0xFF070B12);
  static const Color surface = Color(0xFF0F1623);
  static const Color surfaceAlt = Color(0xFF151E2E);
  static const Color surfaceHover = Color(0xFF1C273B);
  static const Color border = Color(0xFF223048);
  static const Color borderStrong = Color(0xFF334766);

  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);

  static const Color cyan = Color(0xFF22D3EE);
  static const Color cyanSoft = Color(0x2222D3EE);

  static const Color emerald = Color(0xFF10B981);
  static const Color emeraldSoft = Color(0x2210B981);

  static const Color amber = Color(0xFFF59E0B);
  static const Color amberSoft = Color(0x22F59E0B);

  static const Color crimson = Color(0xFFEF4444);
  static const Color crimsonSoft = Color(0x22EF4444);

  static const Color violet = Color(0xFF8B5CF6);
  static const Color violetSoft = Color(0x228B5CF6);

  static Color riskColor(int score) {
    if (score >= 80) return crimson;
    if (score >= 45) return amber;
    return emerald;
  }

  static Color riskSoftColor(int score) {
    if (score >= 80) return crimsonSoft;
    if (score >= 45) return amberSoft;
    return emeraldSoft;
  }
}

class GatekeepTheme {
  GatekeepTheme._();

  static TextStyle mono({
    double fontSize = 12,
    FontWeight fontWeight = FontWeight.w500,
    Color color = GatekeepColors.textPrimary,
    double height = 1.45,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static ThemeData buildDarkTheme() {
    final base = ThemeData.dark(useMaterial3: true);
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
      bodyColor: GatekeepColors.textPrimary,
      displayColor: GatekeepColors.textPrimary,
    );

    return base.copyWith(
      scaffoldBackgroundColor: GatekeepColors.bg,
      colorScheme: const ColorScheme.dark(
        primary: GatekeepColors.cyan,
        onPrimary: Color(0xFF041016),
        secondary: GatekeepColors.emerald,
        onSecondary: Color(0xFF03140E),
        error: GatekeepColors.crimson,
        onError: Colors.white,
        surface: GatekeepColors.surface,
        onSurface: GatekeepColors.textPrimary,
        outline: GatekeepColors.border,
      ),
      textTheme: textTheme,
      cardTheme: CardThemeData(
        color: GatekeepColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: GatekeepColors.border),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: GatekeepColors.border,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: GatekeepColors.surfaceAlt,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: GatekeepColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: GatekeepColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: GatekeepColors.cyan, width: 1.4),
        ),
        labelStyle: const TextStyle(color: GatekeepColors.textSecondary),
        hintStyle: const TextStyle(color: GatekeepColors.textMuted),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: GatekeepColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: GatekeepColors.borderStrong),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: GatekeepColors.surfaceAlt,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: GatekeepColors.textPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: GatekeepColors.borderStrong),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: GatekeepColors.borderStrong),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }
}

/// Concise timestamp formatter (no extra locale package required).
String formatShortTime(DateTime dt) {
  final local = dt.toLocal();
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  final ss = local.second.toString().padLeft(2, '0');
  return '$hh:$mm:$ss';
}

String formatDateTime(DateTime dt) {
  final local = dt.toLocal();
  final d = local.day.toString().padLeft(2, '0');
  final mo = local.month.toString().padLeft(2, '0');
  return '$d/$mo ${formatShortTime(local)}';
}
