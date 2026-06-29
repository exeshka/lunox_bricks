import 'package:flutter/material.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

part 'app_font_theme.tailor.dart';

@TailorMixin()
class AppFontTheme extends ThemeExtension<AppFontTheme>
    with _$AppFontThemeTailorMixin {
  static const dark = AppFontTheme(example: TextStyle());

  static const light = AppFontTheme(example: TextStyle());

  final TextStyle example;

  const AppFontTheme({required this.example});
}
