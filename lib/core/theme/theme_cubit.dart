import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persisted Dark/Light theme cubit (defaults to Dark Mode).
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._prefs)
    : super(
        _prefs?.getString(_prefKey) == 'light'
            ? ThemeMode.light
            : ThemeMode.dark,
      );

  static const String _prefKey = 'car_payoff_theme_mode';
  final SharedPreferences? _prefs;

  Future<void> toggleTheme() async {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await setThemeMode(next);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(mode);
    await _prefs?.setString(_prefKey, mode == ThemeMode.light ? 'light' : 'dark');
  }
}
