import 'package:flutter/material.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

part 'app_colors_theme.tailor.dart';

@TailorMixin()
class AppColorsTheme extends ThemeExtension<AppColorsTheme>
    with _$AppColorsThemeTailorMixin {
  final Color bgColor;
  final Color accentColor;

  static const dark = AppColorsTheme(
    bgColor: Colors.black,
    accentColor: Colors.purpleAccent,
  );

  static const light = AppColorsTheme(
    accentColor: Colors.purple,
    bgColor: Colors.white,
  );

  const AppColorsTheme({required this.bgColor, required this.accentColor});
}
