import 'package:flutter/material.dart';

/// Theme provider - dark mode only
/// This provider enforces a dark-only theme for the app. Methods to toggle
/// between themes were intentionally removed to reduce complexity and
/// maintenance surface.
class ThemeProvider extends ChangeNotifier {
  // Always true - app is dark-only
  bool get isDarkMode => true;
}
