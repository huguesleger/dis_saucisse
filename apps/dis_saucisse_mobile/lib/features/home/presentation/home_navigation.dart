import 'package:dis_saucisse_mobile/core/router/routes.dart';
import 'package:dis_saucisse_mobile/features/home/presentation/bloc/home_cubit.dart';
import 'package:dis_saucisse_mobile/features/burst_sort/domain/entities/burst_sort_scope.dart';
import 'package:dis_saucisse_mobile/features/burst_sort/presentation/burst_sort_scope_query.dart';
import 'package:dis_saucisse_mobile/features/photo_quality/domain/entities/quality_issue.dart';
import 'package:flutter/widgets.dart';

Future<void> openBurstSort(BuildContext context, {required HomeCubit cubit, required BurstSortScope scope}) async {
  final BurstSortQuery query = burstSortScopeToQuery(scope);
  await BurstSortPageRoute(eventId: query.eventId, year: query.year, month: query.month).push<void>(context);
  await cubit.load();
}

Future<void> openQualityReview(BuildContext context, {required HomeCubit cubit, required QualityIssue issue}) async {
  await QualityReviewPageRoute(issue: issue).push<void>(context);
  await cubit.load();
}
