import 'package:core/core.dart';
import 'package:dis_saucisse_mobile/features/memories/data/data_sources/selected_year_data_source.dart';
import 'package:dis_saucisse_mobile/features/memories/domain/selected_year_repository.dart';
import 'package:fpdart/fpdart.dart';

class SelectedYearRepositoryImpl implements SelectedYearRepository {
  SelectedYearRepositoryImpl(this._dataSource);

  final SelectedYearDataSource _dataSource;

  @override
  TaskEither<AppFailure, Option<int>> loadSelectedYear() =>
      _dataSource.loadSelectedYear().map(Option<int>.fromNullable);

  @override
  TaskEither<AppFailure, Unit> saveSelectedYear(Option<int> year) => _dataSource.saveSelectedYear(year.toNullable());
}
