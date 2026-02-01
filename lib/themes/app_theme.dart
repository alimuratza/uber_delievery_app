import 'package:flutter/material.dart';

class AppTheme {
  // WordPress-inspired color palette
  static const Color primary = Color(0xFF0073AA);       // WordPress blue
  static const Color secondary = Color(0xFF23282D);     // Dark gray
  static const Color accent = Color(0xFF00D084);        // Green accent
  static const Color warning = Color(0xFFFFA500);       // Warning orange

  // Neutral palette
  static const Color background = Color(0xFFF1F1F1);    // Light bg (WordPress)
  static const Color surface = Color(0xFFFFFFFF);       // White cards
  static const Color text = Color(0xFF23282D);          // Dark text
  static const Color textLight = Color(0xFF72777C);     // Medium gray
  static const Color textLighter = Color(0xFFA0A5AA);   // Light gray
  static const Color border = Color(0xFFDDD);           // Border color
  static const Color divider = Color(0xFFE5E5E5);       // Divider

  // Semantic colors
  static const Color success = Color(0xFF00D084);
  static const Color error = Color(0xFFDC3545);
  static const Color info = Color(0xFF0073AA);

  // Spacing
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;

  // Border radius
  static const double radiusXs = 2.0;
  static const double radiusSm = 4.0;
  static const double radiusMd = 8.0;
  static const double radiusLg = 12.0;

  // Shadows
  static const BoxShadow cardShadow = BoxShadow(
    color: Color(0x14000000),
    blurRadius: 4,
    offset: Offset(0, 1),
  );

  // Text styles
  static const TextStyle h1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: text,
    height: 1.2,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: text,
    height: 1.3,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w700,
    color: text,
    height: 1.4,
  );

  static const TextStyle h4 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: text,
  );

  static const TextStyle body = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: text,
    height: 1.5,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textLight,
    height: 1.4,
  );

  static const TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: text,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: textLight,
    letterSpacing: 0.3,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: textLighter,
  );
}
