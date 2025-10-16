import 'package:flutter/material.dart';
import 'text_styles.dart';
import 'button_styles.dart';

final ColorScheme _colorScheme = ColorScheme.fromSeed(
  seedColor: const Color(0xFF1565C0), // Azul fuerte (color primario)
);

ThemeData appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: _colorScheme,
  scaffoldBackgroundColor: _colorScheme.surface,
  appBarTheme: AppBarTheme(
    backgroundColor: _colorScheme.primary,
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  floatingActionButtonTheme: floatingActionButtonTheme,
  textTheme: customTextTheme,
);
