import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light);

  // Call this once on app start to restore saved preference
  Future<void> loadSavedTheme() async {
    final saved = SharedPrefsService.themeMode;
    emit(_fromString(saved ?? "system"));
  }

  void setLight() => _set(ThemeMode.light);
  void setDark() => _set(ThemeMode.dark);
  void setSystem() => _set(ThemeMode.system);

  void toggle() {
    // Simple toggle: if currently dark → go light, otherwise → go dark
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    _set(next);
  }

  Future<void> _set(ThemeMode mode) async {
    emit(mode);
    await SharedPrefsService.setThemeMode(_toString(mode));
  }

  // 'light' | 'dark' | 'system'
  String _toString(ThemeMode m) => m.name;
  ThemeMode _fromString(String s) => ThemeMode.values.firstWhere(
    (m) => m.name == s,
    orElse: () => ThemeMode.system,
  );
}
