import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const primary = Color(0xFF36388D);
  static const surface = Color(0xFFF1F0E9);

  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        fontFamily: 'Arial',
        useMaterial3: true,
      );
}
