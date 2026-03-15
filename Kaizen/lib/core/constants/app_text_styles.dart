import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// App typography styles using Google Fonts (Quicksand)
class AppTextStyles {
  AppTextStyles._();

  // Headings
  static TextStyle get h1 => GoogleFonts.quicksand(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF414441),
      );

  static TextStyle get h2 => GoogleFonts.quicksand(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF414441),
      );

  static TextStyle get h3 => GoogleFonts.quicksand(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF414441),
      );

  static TextStyle get h4 => GoogleFonts.quicksand(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: const Color(0xFF414441),
      );

  // Body
  static TextStyle get bodyLarge => GoogleFonts.quicksand(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: const Color(0xFF414441),
      );

  static TextStyle get bodyMedium => GoogleFonts.quicksand(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: const Color(0xFF414441),
      );

  static TextStyle get bodySmall => GoogleFonts.quicksand(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: const Color(0xFF7A7D7A),
      );

  // Labels
  static TextStyle get labelLarge => GoogleFonts.quicksand(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: const Color(0xFF414441),
      );

  static TextStyle get labelMedium => GoogleFonts.quicksand(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: const Color(0xFF414441),
      );

  // Button
  static TextStyle get buttonText => GoogleFonts.quicksand(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      );

  static TextStyle get buttonTextSmall => GoogleFonts.quicksand(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      );

  // Caption
  static TextStyle get caption => GoogleFonts.quicksand(
        fontSize: 11,
        fontWeight: FontWeight.normal,
        color: const Color(0xFF7A7D7A),
      );

  // Overline
  static TextStyle get overline => GoogleFonts.quicksand(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        letterSpacing: 1.5,
        color: const Color(0xFF7A7D7A),
      );
}
