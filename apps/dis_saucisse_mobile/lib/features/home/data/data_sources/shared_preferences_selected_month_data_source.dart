import 'dart:developer';

import 'package:core/core.dart';
import 'package:dis_saucisse_mobile/features/home/data/data_sources/selected_month_data_source.dart';
import 'package:dis_saucisse_mobile/features/home/domain/home_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesSelectedMonthDataSource implements SelectedMonthDataSource {
  SharedPreferencesSelectedMonthDataSource(this._preferences);

  static const String _monthKey = 'home.selected_month';

  final SharedPreferencesAsync _preferences;

  @override
  TaskEither<AppFailure, String?> loadSelectedMonth() =>
      TaskEither<AppFailure, String?>.tryCatch(() => _preferences.getString(_monthKey), _failure);

  @override
  TaskEither<AppFailure, Unit> saveSelectedMonth(String? month) => TaskEither<AppFailure, Unit>.tryCatch(() async {
    await (month == null ? _preferences.remove(_monthKey) : _preferences.setString(_monthKey, month));
    return unit;
  }, _failure);

  AppFailure _failure(Object error, StackTrace stackTrace) {
    log('Selected month storage failed', error: error, stackTrace: stackTrace, name: 'home');
    return const SelectedMonthStorageFailure();
  }
}
