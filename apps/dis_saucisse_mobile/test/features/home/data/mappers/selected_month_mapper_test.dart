import 'package:dis_saucisse_mobile/features/home/data/mappers/selected_month_mapper.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

void main() {
  test('stores a month as year and two digit month', () {
    expect(photoMonthToStoredMonth(const PhotoMonth(year: 2026, month: 3)), '2026-03');
  });

  test('reads back a stored month', () {
    expect(storedMonthToPhotoMonth('2026-03'), some(const PhotoMonth(year: 2026, month: 3)));
  });

  test('reads nothing when no month or an invalid month is stored', () {
    expect(storedMonthToPhotoMonth(null), none<PhotoMonth>());
    expect(storedMonthToPhotoMonth('2026-13'), none<PhotoMonth>());
    expect(storedMonthToPhotoMonth('mars'), none<PhotoMonth>());
  });
}
