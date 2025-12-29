import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static Color primary = const Color(0xFF10B981); // Emerald
  static Color primaryDark = const Color(0xFF059669);
  static Color primaryLight = const Color(0xFFA7F3D0);
  
  // Background Gradients
  static LinearGradient cardGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Colors.white, Color(0xFFF0FDF4)],
  );
  
  // Semantic Colors
  static Color success = const Color(0xFF10B981);
  static Color danger = const Color(0xFFEF4444);
  static Color warning = const Color(0xFFF59E0B);
  static Color info = const Color(0xFF3B82F6);
  
  // Neutral Colors
  static Color background = const Color(0xFFF9FAFB);
  static Color surface = Colors.white;
  static Color textPrimary = const Color(0xFF111827);
  static Color textSecondary = const Color(0xFF6B7280);
  static Color border = const Color(0xFFE5E7EB);
}