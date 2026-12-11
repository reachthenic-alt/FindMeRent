import 'package:material_ui/material_ui.dart';

/// Centralized color palette for FindMeRent light and dark themes.
abstract final class AppColors {
  // Brand & accent colors (green / lime marketplace direction)
  static const Color brandGreen = Color(0xFF15803D);
  static const Color brandGreenLight = Color(0xFF4ADE80);
  static const Color brandGreenContainerLight = Color(0xFFDCFCE7);
  static const Color brandGreenContainerDark = Color(0xFF14532D);

  static const Color accentLime = Color(0xFF65A30D);
  static const Color accentLimeLight = Color(0xFFA3E635);
  static const Color accentLimeContainerLight = Color(0xFFECFCCB);
  static const Color accentLimeContainerDark = Color(0xFF365314);

  // Light surface & text colors
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSurfaceLow = Color(0xFFF8FAF9);
  static const Color lightSurfaceContainer = Color(0xFFF1F5F2);
  static const Color lightSurfaceHigh = Color(0xFFE8EEEA);
  static const Color lightTextPrimary = Color(0xFF111827);
  static const Color lightTextSecondary = Color(0xFF4B5563);
  static const Color lightOutline = Color(0xFFD1D5DB);
  static const Color lightOutlineVariant = Color(0xFFE5E7EB);

  // Dark surface & text colors
  static const Color darkBackground = Color(0xFF0F1411);
  static const Color darkSurfaceLow = Color(0xFF141A16);
  static const Color darkSurfaceContainer = Color(0xFF1A221D);
  static const Color darkSurfaceHigh = Color(0xFF232D27);
  static const Color darkTextPrimary = Color(0xFFF3F4F6);
  static const Color darkTextSecondary = Color(0xFF9CA3AF);
  static const Color darkOutline = Color(0xFF374151);
  static const Color darkOutlineVariant = Color(0xFF263029);

  // Semantic status colors
  static const Color errorLight = Color(0xFFDC2626);
  static const Color errorDark = Color(0xFFF87171);
  static const Color onErrorDark = Color(0xFF450A0A);
}
