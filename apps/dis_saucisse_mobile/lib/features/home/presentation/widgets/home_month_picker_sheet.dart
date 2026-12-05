import 'package:core_ui/core_ui.dart';
import 'package:dis_saucisse_mobile/core/i18n/translations.g.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/month_picker/month_picker_year.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_month_picker_row.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_month_picker_year_section.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';

class HomeMonthPickerSheet extends StatelessWidget {
  const HomeMonthPickerSheet({
    super.key,
    required this.years,
    required this.totalPhotoCount,
    required this.selectedMonth,
  });

  final List<MonthPickerYear> years;
  final int totalPhotoCount;
  final Option<PhotoMonth> selectedMonth;

  @override
  Widget build(BuildContext context) => DsBottomSheet(
    title: t.home.monthPicker.title,
    subtitle: t.home.monthPicker.subtitle,
    child: ListView(
      shrinkWrap: true,
      children: <Widget>[
        HomeMonthPickerRow(
          label: t.home.monthPicker.allMonths,
          photoCount: totalPhotoCount,
          selected: selectedMonth.isNone(),
          onTap: () => Navigator.of(context).pop(none<PhotoMonth>()),
        ),
        for (final MonthPickerYear year in years)
          HomeMonthPickerYearSection(
            year: year,
            selectedMonth: selectedMonth,
            onSelected: (PhotoMonth month) => Navigator.of(context).pop(some(month)),
          ),
      ],
    ),
  );
}
