import 'package:flutter/material.dart';

const TextStyle counterNumberStyle = TextStyle(
  fontSize: 72,
  fontWeight: FontWeight.bold,
  color: Colors.black87,
);

const TextStyle counterLabelStyle = TextStyle(
  fontSize: 20,
  fontWeight: FontWeight.w500,
  color: Colors.black54,
  letterSpacing: 1.2,
);

final TextTheme customTextTheme = TextTheme(
  displayLarge: counterNumberStyle,
  bodyLarge: counterLabelStyle,
);
