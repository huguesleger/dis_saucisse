import 'package:core/core.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class SelectedMonthRepository {
  TaskEither<AppFailure, Option<PhotoMonth>> loadSelectedMonth();

  TaskEither<AppFailure, Unit> saveSelectedMonth(Option<PhotoMonth> month);
}
