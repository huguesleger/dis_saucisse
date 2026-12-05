import 'package:dis_saucisse_mobile/features/home/presentation/month_picker/month_picker_year.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/library_photo.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/rules/photo_months.dart';

List<MonthPickerYear> monthPickerYears(List<PhotoMonth> monthsNewestFirst, List<LibraryPhoto> photosLeftToSort) =>
    monthsNewestFirst
        .map((PhotoMonth month) => month.year)
        .toSet()
        .map(
          (int year) => MonthPickerYear(
            year: year,
            months: monthsNewestFirst
                .where((PhotoMonth month) => month.year == year)
                .map(
                  (PhotoMonth month) =>
                      MonthPickerMonth(month: month, photoCount: countPhotosIn(photosLeftToSort, month)),
                )
                .toList(),
          ),
        )
        .toList();
