import 'package:archi_test/src/core/theme/app/color_theme/app_colors_theme.dart';
import 'package:archi_test/src/core/theme/app/font_theme/app_font_theme.dart';
import 'package:flutter/material.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

part 'app_theme.tailor.dart';

@TailorMixin()
class AppTheme extends ThemeExtension<AppTheme> with _$AppThemeTailorMixin {
  @override
  final AppColorsTheme colorTheme;
  @override
  final AppFontTheme fontTheme;

  const AppTheme({required this.colorTheme, required this.fontTheme});

  /// Light theme
  static final light = AppTheme(
    colorTheme: AppColorsTheme.light,
    fontTheme: AppFontTheme.light,
  );

  /// Dark theme
  static final dark = AppTheme(
    colorTheme: AppColorsTheme.dark,
    fontTheme: AppFontTheme.dark,
  );

  @override
  ThemeData get darkTheme => ThemeData(
    extensions: [AppTheme.dark],
    colorScheme: ColorScheme.dark(
      primary: colorTheme.bgColor,
      onPrimary: colorTheme.bgColor,
      // secondary: colorTheme.bgTentary,
      // onSecondary: colorTheme.bg,
      // error: colorTheme.errorColor,
      // onError: colorTheme.contrastTextColor,
      // surface: colorTheme.bg,
      // onSurface: colorTheme.bg,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      strokeWidth: 8,

      color: colorTheme.accentColor,
    ),
  );

  @override
  ThemeData get lightTheme => ThemeData(
    extensions: [AppTheme.light],
    colorScheme: ColorScheme.light(
      primary: colorTheme.bgColor,
      onPrimary: colorTheme.bgColor,
      // secondary: colorTheme.bgTentary,
      // onSecondary: colorTheme.bg,
      // error: colorTheme.errorColor,
      // onError: colorTheme.contrastTextColor,
      // surface: colorTheme.bg,
      // onSurface: colorTheme.bg,
    ),

    progressIndicatorTheme: ProgressIndicatorThemeData(
      circularTrackColor: colorTheme.accentColor,
      color: colorTheme.accentColor,
      strokeWidth: 8,
    ),
  );
}
