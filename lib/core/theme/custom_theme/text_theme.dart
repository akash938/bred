import 'package:flutter/material.dart';

class AppTextTheme {
  AppTextTheme._();

  static TextStyle _style({required double size, required FontWeight weight}) {
    return TextStyle(
      inherit: true,
      fontSize: size,
      fontWeight: weight,
      fontFamily: 'SfProRounded',
    );
  }

  static TextTheme baseTextTheme = TextTheme(
    headlineLarge: _style(size: 24, weight: FontWeight.w600),
    headlineMedium: _style(size: 22, weight: FontWeight.w500),
    headlineSmall: _style(size: 16, weight: FontWeight.w500),

    titleLarge: _style(size: 20, weight: FontWeight.w600),
    titleMedium: _style(size: 18, weight: FontWeight.w500),
    titleSmall: _style(size: 14, weight: FontWeight.w500),

    bodyLarge: _style(size: 16, weight: FontWeight.normal),
    bodyMedium: _style(size: 14, weight: FontWeight.normal),
    bodySmall: _style(size: 12, weight: FontWeight.normal),

    labelLarge: _style(size: 14, weight: FontWeight.w600),
    labelMedium: _style(size: 12, weight: FontWeight.w600),
  );
}
