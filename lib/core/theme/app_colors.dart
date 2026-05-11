import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Palette
  static const Color primary = Color(0xFF2E7D32);
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF1B5E20);
  static const Color primarySurface = Color(0xFFE8F5E9);

  // Secondary
  static const Color secondary = Color(0xFF81C784);
  static const Color secondaryLight = Color(0xFFA5D6A7);
  static const Color secondaryDark = Color(0xFF66BB6A);

  // Accent
  static const Color accent = Color(0xFFFFA726);
  static const Color accentLight = Color(0xFFFFCC80);
  static const Color accentDark = Color(0xFFEF6C00);

  // Background
  static const Color background = Color(0xFFF5F9F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF0F4F0);

  // Text
  static const Color textPrimary = Color(0xFF1A2E1A);
  static const Color textSecondary = Color(0xFF5A6B5A);
  static const Color textHint = Color(0xFF9CAA9C);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Status
  static const Color success = Color(0xFF43A047);
  static const Color warning = Color(0xFFFFA726);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF42A5F5);

  // Severity
  static const Color severityLow = Color(0xFF66BB6A);
  static const Color severityMedium = Color(0xFFFFA726);
  static const Color severityHigh = Color(0xFFEF5350);
  static const Color severityCritical = Color(0xFFB71C1C);

  // UI Elements
  static const Color border = Color(0xFFE0E8E0);
  static const Color divider = Color(0xFFEBF0EB);
  static const Color inputFill = Color(0xFFF5F8F5);
  static const Color chipBackground = Color(0xFFE8F5E9);
  static const Color shadow = Color(0x1A2E7D32);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2E7D32), Color(0xFF43A047)],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF66BB6A), Color(0xFF81C784)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF8F00), Color(0xFFFFA726)],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF1B5E20),
      Color(0xFF2E7D32),
      Color(0xFF388E3C),
    ],
  );

  static const LinearGradient scannerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF00C853),
      Color(0xFF2E7D32),
      Color(0xFF1B5E20),
    ],
  );

  static const LinearGradient weatherGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF42A5F5),
      Color(0xFF1E88E5),
    ],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFF5F9F5),
    ],
  );
}
