import 'package:dis_saucisse_mobile/features/home/presentation/month_picker/month_picker_rules.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/month_picker/month_picker_year.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/library_photo.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/photo_fixtures.dart';

void main() {
  final List<LibraryPhoto> photos = <LibraryPhoto>[
    photoTakenAt('tree-1', DateTime(2026, 12, 2)),
    photoTakenAt('tree-2', DateTime(2026, 12, 3)),
    photoTakenAt('cake', DateTime(2026, 11, 7)),
    photoTakenAt('beach', DateTime(2025, 8, 14)),
  ];
  const List<PhotoMonth> months = <PhotoMonth>[
    PhotoMonth(year: 2026, month: 12),
    PhotoMonth(year: 2026, month: 11),
    PhotoMonth(year: 2025, month: 8),
  ];

  test('groups the months by year, newest first', () {
    final List<MonthPickerYear> years = monthPickerYears(months, photos);

    expect(years.map((MonthPickerYear year) => year.year), <int>[2026, 2025]);
    expect(years.first.months.map((MonthPickerMonth entry) => entry.month), months.take(2));
    expect(years.last.months.map((MonthPickerMonth entry) => entry.month), months.skip(2));
  });

  test('counts the photos left to sort in each month', () {
    final List<MonthPickerYear> years = monthPickerYears(months, photos);

    expect(
      years.expand((MonthPickerYear year) => year.months).map((MonthPickerMonth entry) => entry.photoCount),
      <int>[2, 1, 1],
    );
  });

  test('has no year without months', () {
    expect(monthPickerYears(const <PhotoMonth>[], photos), isEmpty);
  });
}
