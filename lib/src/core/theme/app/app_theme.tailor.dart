// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_theme.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$AppThemeTailorMixin on ThemeExtension<AppTheme> {
  AppColorsTheme get colorTheme;
  AppFontTheme get fontTheme;
  ThemeData get darkTheme;
  ThemeData get lightTheme;

  @override
  AppTheme copyWith({
    AppColorsTheme? colorTheme,
    AppFontTheme? fontTheme,
    ThemeData? darkTheme,
    ThemeData? lightTheme,
  }) {
    return AppTheme(
      colorTheme: colorTheme ?? this.colorTheme,
      fontTheme: fontTheme ?? this.fontTheme,
    );
  }

  @override
  AppTheme lerp(covariant ThemeExtension<AppTheme>? other, double t) {
    if (other is! AppTheme) return this as AppTheme;
    return AppTheme(
      colorTheme: colorTheme.lerp(other.colorTheme, t),
      fontTheme: fontTheme.lerp(other.fontTheme, t),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppTheme &&
            const DeepCollectionEquality().equals(
              colorTheme,
              other.colorTheme,
            ) &&
            const DeepCollectionEquality().equals(fontTheme, other.fontTheme) &&
            const DeepCollectionEquality().equals(darkTheme, other.darkTheme) &&
            const DeepCollectionEquality().equals(
              lightTheme,
              other.lightTheme,
            ));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(colorTheme),
      const DeepCollectionEquality().hash(fontTheme),
      const DeepCollectionEquality().hash(darkTheme),
      const DeepCollectionEquality().hash(lightTheme),
    );
  }
}

extension AppThemeBuildContextProps on BuildContext {
  AppTheme get appTheme => Theme.of(this).extension<AppTheme>()!;
  AppColorsTheme get colorTheme => appTheme.colorTheme;
  AppFontTheme get fontTheme => appTheme.fontTheme;
  ThemeData get darkTheme => appTheme.darkTheme;
  ThemeData get lightTheme => appTheme.lightTheme;
}
