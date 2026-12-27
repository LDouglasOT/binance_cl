import 'package:flutter/material.dart';

const bg = Color(0xFF101426);
const surface = Color(0xFF1B2140);
const accent = Color(0xFF8B7BFF);
const up = Color(0xFF2FBF9A);
const down = Color(0xFFF0647A);
const muted = Color(0xFF98A0C0);

final appTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: bg,
  colorScheme: const ColorScheme.dark(
      primary: accent, onPrimary: bg, surface: bg),
);
