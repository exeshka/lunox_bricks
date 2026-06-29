// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_colors_theme.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$AppColorsThemeTailorMixin on ThemeExtension<AppColorsTheme> {
  Color get bgColor;
  Color get accentColor;

  @override
  AppColorsTheme copyWith({Color? bgColor, Color? accentColor}) {
    return AppColorsTheme(
      bgColor: bgColor ?? this.bgColor,
      accentColor: accentColor ?? this.accentColor,
    );
  }

  @override
  AppColorsTheme lerp(
    covariant ThemeExtension<AppColorsTheme>? other,
    double t,
  ) {
    if (other is! AppColorsTheme) return this as AppColorsTheme;
    return AppColorsTheme(
      bgColor: Color.lerp(bgColor, other.bgColor, t)!,
      accentColor: Color.lerp(accentColor, other.accentColor, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppColorsTheme &&
            const DeepCollectionEquality().equals(bgColor, other.bgColor) &&
            const DeepCollectionEquality().equals(
              accentColor,
              other.accentColor,
            ));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(bgColor),
      const DeepCollectionEquality().hash(accentColor),
    );
  }
}

extension AppColorsThemeBuildContextProps on BuildContext {
  AppColorsTheme get appColorsTheme =>
      Theme.of(this).extension<AppColorsTheme>()!;
  Color get bgColor => appColorsTheme.bgColor;
  Color get accentColor => appColorsTheme.accentColor;
}
