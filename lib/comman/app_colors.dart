import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF0F766E);
  static const Color primaryDark = Color(0xFF134E4A);
  static const Color background = Color(0xFFF5F3EE);
  static const Color surface = Colors.white;
  static const Color accent = Color(0xFF6D28D9);

  static Color faded(Color color, double alpha) {
    return color.withValues(alpha: alpha);
  }
}