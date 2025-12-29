import 'package:flutter/material.dart';

class AppColors {
  // Gradient Background
  static LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Colors.blue.shade700, Colors.teal.shade400],
  );

  static LinearGradient cardGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Colors.white, Colors.blue.shade50],
  );

  // Colors
  static Color primaryColor = Colors.blue.shade700;
  static Color accentColor = Colors.teal.shade400;
  static Color dangerColor = Colors.red.shade600;
  static Color successColor = Colors.green.shade600;
  static Color warningColor = Colors.orange.shade600;
  static Color lightBackground = Colors.grey.shade50;
}