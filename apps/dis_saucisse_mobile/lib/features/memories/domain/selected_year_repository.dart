import 'package:core/core.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class SelectedYearRepository {
  TaskEither<AppFailure, Option<int>> loadSelectedYear();

  TaskEither<AppFailure, Unit> saveSelectedYear(Option<int> year);
}
