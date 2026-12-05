import 'package:core/core.dart';
import 'package:dis_saucisse_mobile/features/home/data/data_sources/selected_month_data_source.dart';
import 'package:dis_saucisse_mobile/features/home/data/mappers/selected_month_mapper.dart';
import 'package:dis_saucisse_mobile/features/home/domain/selected_month_repository.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:fpdart/fpdart.dart';

class SelectedMonthRepositoryImpl implements SelectedMonthRepository {
  SelectedMonthRepositoryImpl(this._dataSource);

  final SelectedMonthDataSource _dataSource;

  @override
  TaskEither<AppFailure, Option<PhotoMonth>> loadSelectedMonth() =>
      _dataSource.loadSelectedMonth().map(storedMonthToPhotoMonth);

  @override
  TaskEither<AppFailure, Unit> saveSelectedMonth(Option<PhotoMonth> month) =>
      _dataSource.saveSelectedMonth(month.map(photoMonthToStoredMonth).toNullable());
}
