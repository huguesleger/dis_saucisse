import 'dart:developer';

import 'package:core/core.dart';
import 'package:dis_saucisse_mobile/features/memories/data/data_sources/selected_year_data_source.dart';
import 'package:dis_saucisse_mobile/features/memories/domain/memories_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesSelectedYearDataSource implements SelectedYearDataSource {
  SharedPreferencesSelectedYearDataSource(this._preferences);

  static const String _yearKey = 'memories.selected_year';

  final SharedPreferencesAsync _preferences;

  @override
  TaskEither<AppFailure, int?> loadSelectedYear() =>
      TaskEither<AppFailure, int?>.tryCatch(() => _preferences.getInt(_yearKey), _failure);

  @override
  TaskEither<AppFailure, Unit> saveSelectedYear(int? year) => TaskEither<AppFailure, Unit>.tryCatch(() async {
    await (year == null ? _preferences.remove(_yearKey) : _preferences.setInt(_yearKey, year));
    return unit;
  }, _failure);

  AppFailure _failure(Object error, StackTrace stackTrace) {
    log('Selected year storage failed', error: error, stackTrace: stackTrace, name: 'memories');
    return const SelectedYearStorageFailure();
  }
}
