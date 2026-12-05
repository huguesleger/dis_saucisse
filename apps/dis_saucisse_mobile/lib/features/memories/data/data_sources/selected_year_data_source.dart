import 'package:core/core.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class SelectedYearDataSource {
  TaskEither<AppFailure, int?> loadSelectedYear();

  TaskEither<AppFailure, Unit> saveSelectedYear(int? year);
}
