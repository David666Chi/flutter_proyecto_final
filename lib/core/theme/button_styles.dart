import 'package:flutter/material.dart';

final FloatingActionButtonThemeData floatingActionButtonTheme =
    FloatingActionButtonThemeData(
  backgroundColor: const Color(0xFF1565C0),
  foregroundColor: Colors.white,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
  ),
  elevation: 4,
);

final IconButtonThemeData iconButtonTheme = IconButtonThemeData(
  style: ButtonStyle(
    iconColor: WidgetStateProperty.all(const Color(0xFF1565C0)),
    overlayColor:
        WidgetStateProperty.all(const Color(0xFF1565C0).withOpacity(0.1)),
  ),
);
