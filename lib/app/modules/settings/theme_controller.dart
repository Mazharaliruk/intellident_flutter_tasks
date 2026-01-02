import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Controller for managing app theme (light/dark mode)
/// Uses GetX for state management and GetStorage for persistence
class ThemeController extends GetxController {
  // Storage instance
  final _storage = GetStorage();
  
  // Storage key for theme preference
  static const String _themeKey = 'isDarkMode';
  
  // Observable for dark mode state
  final RxBool isDarkMode = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    // Load saved theme preference
    loadThemePreference();
  }
  
  /// Load theme preference from storage
  void loadThemePreference() {
    isDarkMode.value = _storage.read(_themeKey) ?? false;
  }
  
  /// Toggle between light and dark theme
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    _storage.write(_themeKey, isDarkMode.value);
    
    // Apply theme change
    Get.changeThemeMode(
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
    );
  }
  
  /// Get current theme mode
  ThemeMode get themeMode =>
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light;
}
