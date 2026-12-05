import 'package:core_ui/core_ui.dart';
import 'package:dis_saucisse_mobile/core/formatting/french_dates.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/month_picker/month_picker_year.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_month_picker_row.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';

class HomeMonthPickerYearSection extends StatelessWidget {
  const HomeMonthPickerYearSection({
    super.key,
    required this.year,
    required this.selectedMonth,
    required this.onSelected,
  });

  final MonthPickerYear year;
  final Option<PhotoMonth> selectedMonth;
  final ValueChanged<PhotoMonth> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: DsSpacing.xxs,
    children: <Widget>[
      Padding(
        padding: const EdgeInsets.only(left: DsSpacing.m, top: DsSpacing.m, bottom: DsSpacing.xxs),
        child: Text('${year.year}', style: DsTextStyles.titleM),
      ),
      for (final MonthPickerMonth entry in year.months)
        HomeMonthPickerRow(
          label: capitalizedFrenchMonthName(entry.month.month),
          photoCount: entry.photoCount,
          selected: selectedMonth == some(entry.month),
          onTap: () => onSelected(entry.month),
        ),
    ],
  );
}
