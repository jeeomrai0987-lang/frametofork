// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class F2fColors {
  static const bg = Color(0xFF071B18);
  static const bgGlow = Color(0xFF153D30);
  static const sidebar = Color(0xFF091F1B);
  static const card = Color(0xFF102720);
  static const cardDeep = Color(0xFF0C211C);
  static const inset = Color(0xFF142F26);
  static const hashBg = Color(0xFF091B17);
  static const border = Color(0xFF1E3C31);
  static const borderStrong = Color(0xFF2B6348);

  static const text = Color(0xFFE8F2ED);
  static const textSub = Color(0xFFB5C9BD);
  static const muted = Color(0xFF86A196);
  static const eyebrow = Color(0xFF7BA693);

  static const mint = Color(0xFF8DE5AE);
  static const mintBright = Color(0xFFA8EBBD);
  static const mintDarkText = Color(0xFF0B2A1D);
  static const mintBg = Color(0xFF173C2C);

  static const blue = Color(0xFF82B7FF);
  static const blueLine = Color(0xFF74A9FF);
  static const blueBg = Color(0xFF172F49);

  static const amber = Color(0xFFF3C36F);
  static const amberBg = Color(0xFF45351D);

  static const violet = Color(0xFFC3A4FF);
  static const violetBg = Color(0xFF302849);

  static const danger = Color(0xFFFFC1A8);
  static const dangerBg = Color(0xFF44271F);
  static const dangerBorder = Color(0xFF8B4937);
}

ThemeData buildF2fTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: F2fColors.bg,
    colorScheme: const ColorScheme.dark(
      primary: F2fColors.mintBright,
      onPrimary: F2fColors.mintDarkText,
      surface: F2fColors.card,
      onSurface: F2fColors.text,
      error: F2fColors.danger,
    ),
    textTheme: GoogleFonts.dmSansTextTheme(base.textTheme).apply(
      bodyColor: F2fColors.text,
      displayColor: F2fColors.text,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: F2fColors.hashBg,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF315044)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF315044)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: F2fColors.mint),
      ),
      labelStyle: const TextStyle(color: F2fColors.muted, fontSize: 13),
      hintStyle: const TextStyle(color: Color(0xFF66877A), fontSize: 13),
    ),
  );
}

TextStyle headingStyle(double size, {FontWeight weight = FontWeight.w800}) {
  return GoogleFonts.manrope(
    fontSize: size,
    fontWeight: weight,
    color: F2fColors.text,
    letterSpacing: -0.6,
  );
}

TextStyle monoStyle(
  double size, {
  Color color = F2fColors.eyebrow,
  double letterSpacing = 1.0,
  FontWeight weight = FontWeight.w500,
}) {
  return GoogleFonts.dmMono(
    fontSize: size,
    color: color,
    letterSpacing: letterSpacing,
    fontWeight: weight,
  );
}
