import 'package:core_ui/core_ui.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/month_picker/month_picker_year.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_month_picker_row.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_month_picker_sheet.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

const PhotoMonth _november = PhotoMonth(year: 2026, month: 11);
const PhotoMonth _august = PhotoMonth(year: 2025, month: 8);

const List<MonthPickerYear> _years = <MonthPickerYear>[
  MonthPickerYear(year: 2026, months: <MonthPickerMonth>[MonthPickerMonth(month: _november, photoCount: 48)]),
  MonthPickerYear(year: 2025, months: <MonthPickerMonth>[MonthPickerMonth(month: _august, photoCount: 1)]),
];

void main() {
  Future<List<Option<PhotoMonth>?>> openSheet(WidgetTester tester, Option<PhotoMonth> selectedMonth) async {
    final List<Option<PhotoMonth>?> picked = <Option<PhotoMonth>?>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () async => picked.add(
              await DsBottomSheet.show<Option<PhotoMonth>>(
                context,
                builder: (_) => HomeMonthPickerSheet(years: _years, totalPhotoCount: 49, selectedMonth: selectedMonth),
              ),
            ),
            child: const Text('Ouvrir'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Ouvrir'));
    await tester.pumpAndSettle();
    return picked;
  }

  testWidgets('lists the months by year with their photos left to sort', (WidgetTester tester) async {
    await openSheet(tester, none());

    expect(find.text('Tous les mois'), findsOneWidget);
    expect(find.text('49 photos à trier'), findsOneWidget);
    expect(find.text('2026'), findsOneWidget);
    expect(find.text('Novembre'), findsOneWidget);
    expect(find.text('48 photos à trier'), findsOneWidget);
    expect(find.text('2025'), findsOneWidget);
    expect(find.text('Août'), findsOneWidget);
    expect(find.text('1 photo à trier'), findsOneWidget);
  });

  testWidgets('marks the selected month', (WidgetTester tester) async {
    await openSheet(tester, some(_november));

    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
    expect(
      tester
          .widgetList<HomeMonthPickerRow>(find.byType(HomeMonthPickerRow))
          .where((HomeMonthPickerRow row) => row.selected)
          .map((HomeMonthPickerRow row) => row.label),
      <String>['Novembre'],
    );
  });

  testWidgets('returns the tapped month', (WidgetTester tester) async {
    final List<Option<PhotoMonth>?> picked = await openSheet(tester, none());

    await tester.tap(find.text('Août'));
    await tester.pumpAndSettle();

    expect(picked, <Option<PhotoMonth>?>[some(_august)]);
  });

  testWidgets('returns no month when every month is chosen', (WidgetTester tester) async {
    final List<Option<PhotoMonth>?> picked = await openSheet(tester, some(_november));

    await tester.tap(find.text('Tous les mois'));
    await tester.pumpAndSettle();

    expect(picked, <Option<PhotoMonth>?>[none<PhotoMonth>()]);
  });
}
