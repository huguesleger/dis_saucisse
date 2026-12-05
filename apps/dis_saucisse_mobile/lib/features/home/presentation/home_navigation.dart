import 'package:dis_saucisse_mobile/core/router/routes.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/bloc/home_cubit.dart';
import 'package:dis_saucisse_mobile/features/burst_sort/domain/entities/burst_sort_scope.dart';
import 'package:dis_saucisse_mobile/features/burst_sort/presentation/burst_sort_scope_query.dart';
import 'package:dis_saucisse_mobile/features/photo_quality/domain/entities/quality_issue.dart';
import 'package:core_ui/core_ui.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/month_picker/month_picker_rules.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/widgets/home_month_picker_sheet.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart';

Future<void> openBurstSort(BuildContext context, {required HomeCubit cubit, required BurstSortScope scope}) async {
  final BurstSortQuery query = burstSortScopeToQuery(scope);
  await BurstSortPageRoute(eventId: query.eventId, year: query.year, month: query.month).push<void>(context);
  await cubit.load();
}

Future<void> openQualityReview(BuildContext context, {required HomeCubit cubit, required QualityIssue issue}) async {
  await QualityReviewPageRoute(issue: issue).push<void>(context);
  await cubit.load();
}

Future<void> openMonthPicker(BuildContext context, {required HomeCubit cubit, required HomeLoaded state}) async {
  final Option<PhotoMonth>? month = await DsBottomSheet.show<Option<PhotoMonth>>(
    context,
    builder: (BuildContext context) => HomeMonthPickerSheet(
      years: monthPickerYears(state.months, state.photosLeftToSort),
      totalPhotoCount: state.photosLeftToSort.length,
      selectedMonth: state.selectedMonth,
    ),
  );
  if (month != null) await cubit.selectMonth(month);
}
