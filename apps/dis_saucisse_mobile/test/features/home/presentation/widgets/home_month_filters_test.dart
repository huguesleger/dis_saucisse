import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_month_filters.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

final List<PhotoMonth> _months = <PhotoMonth>[
  for (int month = 12; month >= 1; month--) PhotoMonth(year: 2024, month: month),
];

Widget _filters(Option<PhotoMonth> selectedMonth) => MaterialApp(
  home: Scaffold(
    body: SizedBox(
      width: 360,
      child: HomeMonthFilters(months: _months, selectedMonth: selectedMonth, onSelected: (_) {}),
    ),
  ),
);

bool _isOnScreen(WidgetTester tester, String label) {
  final Rect chip = tester.getRect(find.text(label));
  return chip.left >= 0 && chip.right <= 360;
}

void main() {
  testWidgets('scrolls to the month picked outside the row', (WidgetTester tester) async {
    await tester.pumpWidget(_filters(none()));
    expect(_isOnScreen(tester, 'Janvier 2024'), isFalse);

    await tester.pumpWidget(_filters(some(const PhotoMonth(year: 2024, month: 1))));
    await tester.pumpAndSettle();

    expect(_isOnScreen(tester, 'Janvier 2024'), isTrue);
  });

  testWidgets('shows the saved month when the home opens', (WidgetTester tester) async {
    await tester.pumpWidget(_filters(some(const PhotoMonth(year: 2024, month: 2))));
    await tester.pumpAndSettle();

    expect(_isOnScreen(tester, 'Février 2024'), isTrue);
  });
}
