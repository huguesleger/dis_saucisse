import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:fpdart/fpdart.dart';

String photoMonthToStoredMonth(PhotoMonth month) => '${month.year}-${month.month.toString().padLeft(2, '0')}';

Option<PhotoMonth> storedMonthToPhotoMonth(String? stored) =>
    Option<String>.fromNullable(stored).flatMap((String value) {
      final List<String> parts = value.split('-');
      final Option<int> year = Option<int>.fromNullable(parts.isNotEmpty ? int.tryParse(parts.first) : null);
      final Option<int> month = Option<int>.fromNullable(parts.length == 2 ? int.tryParse(parts.last) : null);
      return year.flatMap(
        (int y) => month.filter((int m) => m >= 1 && m <= 12).map((int m) => PhotoMonth(year: y, month: m)),
      );
    });
