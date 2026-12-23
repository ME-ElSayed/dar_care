import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:patient_app/core/utils/cache_helper.dart';

final class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._cache) : super(ThemeMode.system);

  static const String _themeKey = 'dar_care.themeMode';

  final CacheHelper _cache;

  Future<void> loadTheme() async {
    final String savedMode = await _cache.getString(_themeKey);
    if (savedMode.isEmpty) return;

    emit(
      ThemeMode.values.firstWhere(
        (ThemeMode mode) => mode.name == savedMode,
        orElse: () => ThemeMode.system,
      ),
    );
  }

  Future<void> updateTheme(ThemeMode mode) async {
    final bool saved = await _cache.setData(_themeKey, mode.name);
    if (!saved) {
      throw StateError('Unable to save the selected theme mode.');
    }
    emit(mode);
  }
}
