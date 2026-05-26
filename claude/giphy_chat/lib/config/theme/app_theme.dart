// lib/config/theme/app_theme.dart

import 'package:flutter/material.dart';

class AppTheme {
  ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.teal,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF0B141A),
    );
  }
}
