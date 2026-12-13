import 'package:flutter/material.dart';

/// Exact color palette, gradients, and text styles for Relative Clause Connector.
class AppColors {
  AppColors._();

  // Core palette constants from specification
  static const Color brandy = Color(0xFFE2C6A2);
  static const Color vistaBlue = Color(0xFF8CD9B1);
  static const Color puertoRico = Color(0xFF4BCEC1);
  static const Color danube = Color(0xFF6F9ED8);
  static const Color havelockBlue = Color(0xFF3D96D6);

  // Surface, background, and text colors
  static const Color background = Color(0xFFF7F9FC);
  static const Color cardSurface = Colors.white;
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color borderLight = Color(0xFFE2E8F0);

  // Feedback semantic colors
  static const Color successSurface = Color(0xFFECFDF5);
  static const Color successBorder = Color(0xFF8CD9B1);
  static const Color successText = Color(0xFF065F46);

  static const Color errorCoral = Color(0xFFE11D48);
  static const Color errorSurface = Color(0xFFFFF1F2);
  static const Color errorBorder = Color(0xFFFDA4AF);

  // Primary gradient combining Havelock Blue, Danube, and Puerto Rico
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [havelockBlue, danube, puertoRico],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient buttonGradient = LinearGradient(
    colors: [havelockBlue, puertoRico],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // Shared typography styles
  static const TextStyle headingLarge = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: textPrimary,
    letterSpacing: -0.3,
  );

  static const TextStyle headingMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: textPrimary,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w500,
    color: textPrimary,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    height: 1.45,
  );
}
