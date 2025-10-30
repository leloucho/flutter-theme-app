import 'package:flutter/material.dart';

class CustomThemeExtension extends ThemeExtension<CustomThemeExtension> {
  final Color? customCardColor;
  final Color? successColor;

  const CustomThemeExtension({
    required this.customCardColor,
    required this.successColor,
  });

  @override
  CustomThemeExtension copyWith({
    Color? customCardColor,
    Color? successColor,
  }) {
    return CustomThemeExtension(
      customCardColor: customCardColor ?? this.customCardColor,
      successColor: successColor ?? this.successColor,
    );
  }

  @override
  CustomThemeExtension lerp(
      ThemeExtension<CustomThemeExtension>? other, double t) {
    if (other is! CustomThemeExtension) return this;
    return CustomThemeExtension(
      customCardColor:
          Color.lerp(customCardColor, other.customCardColor, t),
      successColor: Color.lerp(successColor, other.successColor, t),
    );
  }
}
