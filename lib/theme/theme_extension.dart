import 'package:flutter/material.dart';

@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  final Color? customAccent;

  const CustomColors({required this.customAccent});

  static const light = CustomColors(customAccent: Colors.amber);
  static const dark = CustomColors(customAccent: Colors.deepOrange);

  @override
  CustomColors copyWith({Color? customAccent}) {
    return CustomColors(
      customAccent: customAccent ?? this.customAccent,
    );
  }

  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) return this;
    return CustomColors(
      customAccent: Color.lerp(customAccent, other.customAccent, t),
    );
  }
}
