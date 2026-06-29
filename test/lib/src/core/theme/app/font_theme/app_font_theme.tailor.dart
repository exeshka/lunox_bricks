// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_font_theme.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$AppFontThemeTailorMixin on ThemeExtension<AppFontTheme> {
  TextStyle get example;

  @override
  AppFontTheme copyWith({TextStyle? example}) {
    return AppFontTheme(example: example ?? this.example);
  }

  @override
  AppFontTheme lerp(covariant ThemeExtension<AppFontTheme>? other, double t) {
    if (other is! AppFontTheme) return this as AppFontTheme;
    return AppFontTheme(example: TextStyle.lerp(example, other.example, t)!);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppFontTheme &&
            const DeepCollectionEquality().equals(example, other.example));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(example),
    );
  }
}

extension AppFontThemeBuildContextProps on BuildContext {
  AppFontTheme get appFontTheme => Theme.of(this).extension<AppFontTheme>()!;
  TextStyle get example => appFontTheme.example;
}
