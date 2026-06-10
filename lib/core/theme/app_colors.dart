import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  // Primary Colors
  static const Color primaryColor = Color(0xFF4F46E5); // Indigo/Purple
  static const Color primaryLight = Color(0xFF818CF8); // Light Purple
  static const Color primaryDark = Color(0xFF3730A3); // Dark Purple

  // Secondary Colors
  static const Color secondaryDarkColor = Color(0xFF1E293B); // Dark Slate
  static const Color secondaryLight = Color(0xFF334155); // Medium Slate

  // Status Colors
  static const Color successColor = Color(0xFF2E7D32); // Green Text
  static const Color successBg = Color(0xFFE8F5E9); // Light Green Background
  static const Color successLight = Color(0xFF66BB6A); // Light Green

  static const Color dangerColor = Color(0xFFC62828); // Red Text
  static const Color dangerBg = Color(0xFFFFEBEE); // Light Red Background
  static const Color dangerLight = Color(0xFFEF5350); // Light Red

  // Background Colors
  static const Color appBackgroundColor = Color(0xFFF8FAFC); // Very Light Blue/Gray
  static const Color surfaceColor = Color(0xFFFFFFFF); // White
  static const Color cardBackground = Color(0xFFFFFFFF); // White Cards

  // Text Colors
  static const Color textPrimary = Color(0xFF111827); // Dark Gray/Black
  static const Color textSecondary = Color(0xFF6B7280); // Medium Gray
  static const Color textPlaceholder = Color(0xFF9CA3AF); // Light Gray
  static const Color textLight = Color(0xFFF3F4F6); // Very Light Gray

  // Border & Divider
  static const Color borderColor = Color(0xFFE5E7EB); // Light Gray Border
  static const Color dividerColor = Color(0xFFF3F4F6); // Divider

  // Special Colors
  static const Color whatsappGreen = Color(0xFF25D366); // WhatsApp Green
  static const Color infoBannerBg = Color(0xFFFFFDE7); // Light Yellow
  static const Color sharedLedgerBlue = Color(0xFF0288D1); // Blue for Shared Ledgers
  static const Color warningOrange = Color(0xFFFF9800); // Orange for warnings

  // Avatar Colors (Dynamic)
  static const List<Color> avatarColors = [
    Color(0xFFC8E6C9), // Light Green
    Color(0xFFE1BEE7), // Light Purple
    Color(0xFFB2DFDB), // Light Teal
    Color(0xFFFFCCBC), // Light Orange
    Color(0xFFD7CCC8), // Light Brown
    Color(0xFFBBDEFB), // Light Blue
  ];
}
