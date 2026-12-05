import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter/foundation.dart';

@immutable
final class MonthPickerYear {
  const MonthPickerYear({required this.year, required this.months});

  final int year;
  final List<MonthPickerMonth> months;
}

@immutable
final class MonthPickerMonth {
  const MonthPickerMonth({required this.month, required this.photoCount});

  final PhotoMonth month;
  final int photoCount;
}
