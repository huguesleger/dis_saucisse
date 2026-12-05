import 'package:core/core.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class SelectedMonthDataSource {
  TaskEither<AppFailure, String?> loadSelectedMonth();

  TaskEither<AppFailure, Unit> saveSelectedMonth(String? month);
}
