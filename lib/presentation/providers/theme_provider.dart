import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_data_source.dart';
import 'auth_provider.dart';

// Theme StateNotifier
class ThemeNotifier extends StateNotifier<ThemeMode> {
  final LocalDataSource _localDataSource;

  ThemeNotifier(this._localDataSource) : super(ThemeMode.light) {
    _loadTheme();
  }

  void _loadTheme() {
    final isDark = _localDataSource.getThemeMode();
    state = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> toggleTheme() async {
    final isDark = state == ThemeMode.dark;
    state = isDark ? ThemeMode.light : ThemeMode.dark;
    await _localDataSource.saveThemeMode(!isDark);
  }
}

// Theme Provider
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  final localDataSource = ref.watch(localDataSourceProvider);
  return ThemeNotifier(localDataSource);
});
