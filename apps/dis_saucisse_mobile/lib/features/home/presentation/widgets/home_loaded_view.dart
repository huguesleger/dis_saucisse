import 'package:core_ui/core_ui.dart';
import 'package:dis_saucisse_mobile/core/router/routes.dart';
import 'package:dis_saucisse_mobile/features/burst_sort/domain/entities/burst_sort_scope.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/bloc/home_cubit.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/home_event_menu.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/home_navigation.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_bottom_actions.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_events_section.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_greeting.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_month_filters.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_quality_tiles.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_top_bar.dart';
import 'package:dis_saucisse_mobile/features/photo_events/domain/entities/photo_event.dart';
import 'package:dis_saucisse_mobile/features/photo_quality/domain/entities/quality_issue.dart';
import 'package:dis_saucisse_mobile/features/photo_quality/domain/rules/photo_quality_rules.dart';
import 'package:dis_saucisse_mobile/features/photo_quality/presentation/bloc/photo_quality_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeLoadedView extends StatelessWidget {
  const HomeLoadedView({super.key, required this.state});

  final HomeLoaded state;

  static const EdgeInsets _gutter = EdgeInsets.symmetric(horizontal: DsSpacing.l);

  @override
  Widget build(BuildContext context) => Stack(
    children: <Widget>[
      SafeArea(
        bottom: false,
        child: DsRefresh(
          onRefresh: context.read<HomeCubit>().refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(top: DsSpacing.m, bottom: 200),
            children: <Widget>[
              Padding(
                padding: _gutter,
                child: HomeTopBar(
                  onCalendarTap: () => openMonthPicker(context, cubit: context.read<HomeCubit>(), state: state),
                  onComputerTap: () => const TransferPageRoute().push<void>(context),
                ),
              ),
              const SizedBox(height: DsSpacing.xl),
              Padding(
                padding: _gutter,
                child: HomeGreeting(photosToSortCount: state.visiblePhotoCount),
              ),
              const SizedBox(height: DsSpacing.m),
              HomeMonthFilters(
                months: state.months,
                selectedMonth: state.selectedMonth,
                onSelected: context.read<HomeCubit>().selectMonth,
              ),
              const SizedBox(height: DsSpacing.xl),
              Padding(
                padding: _gutter,
                child: BlocBuilder<PhotoQualityCubit, PhotoQualityState>(
                  builder: (BuildContext context, PhotoQualityState quality) => HomeQualityTiles(
                    duplicateCount: photosToReviewCount(
                      QualityIssue.duplicates,
                      state.photosLeftToSort,
                      quality.qualities,
                    ),
                    blurryCount: photosToReviewCount(QualityIssue.blurry, state.photosLeftToSort, quality.qualities),
                    photosLeftToAnalyze: switch (quality) {
                      PhotoQualityAnalyzing(:final int remaining) => remaining,
                      PhotoQualityReady() => 0,
                    },
                    onOpen: (QualityIssue issue) =>
                        openQualityReview(context, cubit: context.read<HomeCubit>(), issue: issue),
                  ),
                ),
              ),
              const SizedBox(height: DsSpacing.xl),
              Padding(
                padding: _gutter,
                child: HomeEventsSection(
                  eventsByMonth: state.visibleEventsByMonth,
                  decisions: state.library.decisions,
                  onEventTap: (PhotoEvent event) =>
                      openBurstSort(context, cubit: context.read<HomeCubit>(), scope: BurstSortEvent(event.id)),
                  onEventMore: (PhotoEvent event) =>
                      openEventMenu(context, cubit: context.read<HomeCubit>(), event: event),
                ),
              ),
            ],
          ),
        ),
      ),
      Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        child: HomeBottomActions(
          onStartSorting: state.photosLeftToSort.isEmpty
              ? null
              : () => openBurstSort(
                  context,
                  cubit: context.read<HomeCubit>(),
                  scope: state.selectedMonth.match<BurstSortScope>(
                    () => const BurstSortAllEvents(),
                    BurstSortMonth.new,
                  ),
                ),
        ),
      ),
    ],
  );
}
