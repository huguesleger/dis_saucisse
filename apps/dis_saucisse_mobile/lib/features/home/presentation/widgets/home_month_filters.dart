import 'package:core_ui/core_ui.dart';
import 'package:dis_saucisse_mobile/core/formatting/french_dates.dart';
import 'package:dis_saucisse_mobile/core/i18n/translations.g.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart' hide State;

class HomeMonthFilters extends StatefulWidget {
  const HomeMonthFilters({super.key, required this.months, required this.selectedMonth, required this.onSelected});

  final List<PhotoMonth> months;
  final Option<PhotoMonth> selectedMonth;
  final ValueChanged<Option<PhotoMonth>> onSelected;

  static const Duration scrollDuration = Duration(milliseconds: 300);

  @override
  State<HomeMonthFilters> createState() => _HomeMonthFiltersState();
}

class _HomeMonthFiltersState extends State<HomeMonthFilters> {
  final GlobalKey _selectedChipKey = GlobalKey();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _revealSelectedChip(Duration.zero);
  }

  @override
  void didUpdateWidget(HomeMonthFilters oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedMonth != widget.selectedMonth) _revealSelectedChip(HomeMonthFilters.scrollDuration);
  }

  void _revealSelectedChip(Duration duration) => WidgetsBinding.instance.addPostFrameCallback((_) {
    final RenderObject? chip = _selectedChipKey.currentContext?.findRenderObject();
    if (chip != null && _scrollController.hasClients) {
      _scrollController.position.ensureVisible(chip, alignment: 0.5, duration: duration, curve: Curves.easeOutCubic);
    }
  });

  @override
  Widget build(BuildContext context) {
    final int currentYear = DateTime.now().year;
    return SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: DsSpacing.l),
      child: Row(
        spacing: DsSpacing.xs,
        children: <Widget>[
          DsFilterChip(
            key: widget.selectedMonth.isNone() ? _selectedChipKey : null,
            label: t.home.allMonths,
            selected: widget.selectedMonth.isNone(),
            onSelected: () => widget.onSelected(none()),
          ),
          for (final PhotoMonth month in widget.months)
            DsFilterChip(
              key: widget.selectedMonth == some(month) ? _selectedChipKey : ValueKey<PhotoMonth>(month),
              label: month.year == currentYear
                  ? capitalizedFrenchMonthName(month.month)
                  : '${capitalizedFrenchMonthName(month.month)} ${month.year}',
              selected: widget.selectedMonth == some(month),
              onSelected: () => widget.onSelected(some(month)),
            ),
        ],
      ),
    );
  }
}
