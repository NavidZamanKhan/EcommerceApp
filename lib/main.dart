import 'package:flutter/material.dart';
import 'ecommerce_app.dart';

class AppThemeData {
  // ─── Primary palette ───
  final Color primary;
  final Color primaryDark;
  final Color primaryLight;
  final Color primaryMuted;

  // ─── Surfaces ───
  final Color surface;
  final Color surfaceAlt;
  final Color cardBorder;
  final Color sheetBg;
  final Color dropdownBg;

  // ─── Accents ───
  final Color accent;
  final Color accentLight;
  final Color chipBg;
  final Color chipSelected;

  // ─── Text ───
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textOnPrimary;

  // ─── Input fields ───
  final Color inputFill;
  final Color inputBorder;
  final Color inputLabel;

  // ─── Status ───
  final Color danger;
  final Color dangerLight;
  final Color snackbar;

  // ─── Badges ───
  final Color badgeBg;
  final Color badgeText;

  // ─── Category colors (mapped by category name) ───
  final Map<String, Color> categoryColors;

  const AppThemeData({
    // Primary
    this.primary = const Color(0xFFBF7B5E),
    this.primaryDark = const Color(0xFF9C5E42),
    this.primaryLight = const Color(0xFFD4A08A),
    this.primaryMuted = const Color(0xFFCB9478),
    // Surfaces
    this.surface = const Color(0xFFFAF7F5),
    this.surfaceAlt = const Color(0xFFF5F0EC),
    this.cardBorder = const Color(0xFFEDE6E0),
    this.sheetBg = const Color(0xFFFAF7F5),
    this.dropdownBg = const Color(0xFFF7F2EE),
    // Accents
    this.accent = const Color(0xFFE8D5C8),
    this.accentLight = const Color(0xFFF3EAE3),
    this.chipBg = const Color(0xFFCDA08A),
    this.chipSelected = const Color(0xFFF0E2D8),
    // Text
    this.textPrimary = const Color(0xFF3D2E24),
    this.textSecondary = const Color(0xFF7A6B60),
    this.textMuted = const Color(0xFFA89B91),
    this.textOnPrimary = const Color(0xFFFFFBF8),
    // Input
    this.inputFill = const Color(0xFFF5EDE7),
    this.inputBorder = const Color(0xFFD4A08A),
    this.inputLabel = const Color(0xFFB08D78),
    // Status
    this.danger = const Color(0xFFC0635A),
    this.dangerLight = const Color(0xFFFAEDE9),
    this.snackbar = const Color(0xFF8B6550),
    // Badges
    this.badgeBg = const Color(0xFFF3EAE3),
    this.badgeText = const Color(0xFF9C5E42),
    // Category colors
    this.categoryColors = const {
      'Tech': Color(0xFF8B6550),
      'Cosmetics': Color(0xFFB07D6A),
      'Fashion': Color(0xFF9C7B5E),
      'Groceries': Color(0xFF7A6B5D),
      'Sports': Color(0xFFA0735C),
      'Home & Kitchen': Color(0xFF8E7060),
      'Books': Color(0xFFAA8B72),
      'Toys': Color(0xFFB5876E),
    },
  });

  Color categoryColor(String category) => categoryColors[category] ?? primary;
}

class AppTheme extends InheritedWidget {
  final AppThemeData data;

  const AppTheme({super.key, required this.data, required super.child});

  static AppThemeData of(BuildContext context) {
    final widget = context.dependOnInheritedWidgetOfExactType<AppTheme>();
    assert(widget != null, 'No AppTheme found in context');
    return widget!.data;
  }

  @override
  bool updateShouldNotify(AppTheme oldWidget) => data != oldWidget.data;
}

void main() {
  const theme = AppThemeData();

  runApp(AppTheme(data: theme, child: const EcommerceApp()));
}
