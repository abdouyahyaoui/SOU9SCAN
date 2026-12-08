import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFF08111F);
  static const surface = Color(0xFF111E30);
  static const card = Color(0xFF17263A);
  static const green = Color(0xFF35D69A);
  static const muted = Color(0xFF91A2B8);
  static const white = Color(0xFFF4F8FC);
}

final ThemeData appTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: AppColors.background,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.green,
    surface: AppColors.surface,
  ),
);
