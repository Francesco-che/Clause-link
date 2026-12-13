import 'package:flutter/material.dart';

/// Visual metadata (color, soft tint, icon, label) for a relative connector.
class ConnectorVisual {
  const ConnectorVisual({
    required this.key,
    required this.label,
    required this.categoryHint,
    required this.accentColor,
    required this.tintColor,
    required this.icon,
  });

  final String key;
  final String label;
  final String categoryHint;
  final Color accentColor;
  final Color tintColor;
  final IconData icon;
}

/// Exact color palette, gradients, connector styles, and text styles.
class AppColors {
  AppColors._();

  // Core palette constants from specification
  static const Color brandy = Color(0xFFE2C6A2);
  static const Color vistaBlue = Color(0xFF8CD9B1);
  static const Color puertoRico = Color(0xFF4BCEC1);
  static const Color danube = Color(0xFF6F9ED8);
  static const Color havelockBlue = Color(0xFF3D96D6);

  // Complementary vivid accents harmonizing with the core palette
  static const Color warmAmber = Color(0xFFD48C3B);
  static const Color mintEmerald = Color(0xFF28A870);
  static const Color softViolet = Color(0xFF7C69EF);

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

  // Primary gradients combining Havelock Blue, Danube, and Puerto Rico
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

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [
      Color(0xFFF3F8FF),
      Color(0xFFF4FBF9),
      Color(0xFFFFF9F2),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Connector-specific color & icon mapping
  static const Map<String, ConnectorVisual> connectorStyles = {
    'who': ConnectorVisual(
      key: 'who',
      label: 'who',
      categoryHint: 'Person',
      accentColor: havelockBlue,
      tintColor: Color(0xFFEAF4FC),
      icon: Icons.person_rounded,
    ),
    'which': ConnectorVisual(
      key: 'which',
      label: 'which',
      categoryHint: 'Thing / Animal',
      accentColor: danube,
      tintColor: Color(0xFFEEF3FB),
      icon: Icons.category_rounded,
    ),
    'that': ConnectorVisual(
      key: 'that',
      label: 'that',
      categoryHint: 'Person / Thing',
      accentColor: puertoRico,
      tintColor: Color(0xFFE8FAF7),
      icon: Icons.auto_awesome_rounded,
    ),
    'whose': ConnectorVisual(
      key: 'whose',
      label: 'whose',
      categoryHint: 'Possession',
      accentColor: warmAmber,
      tintColor: Color(0xFFFDF3E7),
      icon: Icons.vpn_key_rounded,
    ),
    'where': ConnectorVisual(
      key: 'where',
      label: 'where',
      categoryHint: 'Place',
      accentColor: mintEmerald,
      tintColor: Color(0xFFE9F9F1),
      icon: Icons.place_rounded,
    ),
    'omission': ConnectorVisual(
      key: 'omission',
      label: 'Ø Omission',
      categoryHint: 'Object dropped',
      accentColor: softViolet,
      tintColor: Color(0xFFF2EFFE),
      icon: Icons.visibility_off_rounded,
    ),
  };

  /// Detects which connector an answer option represents so it can be
  /// color-coded consistently across fill-in-the-blank, combination, and omission tasks.
  static ConnectorVisual connectorForOption(String option) {
    final String lower = option.toLowerCase();
    if (option.contains('Ø') || lower.contains('omitting')) {
      return connectorStyles['omission']!;
    }

    final RegExp pattern = RegExp(
      r'\b(whose|who|which|where|that)\b',
      caseSensitive: false,
    );
    final RegExpMatch? match = pattern.firstMatch(lower);
    if (match != null) {
      final String matchedKey = match.group(1)!.toLowerCase();
      final ConnectorVisual? visual = connectorStyles[matchedKey];
      if (visual != null) {
        return visual;
      }
    }

    return connectorStyles['that']!;
  }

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
