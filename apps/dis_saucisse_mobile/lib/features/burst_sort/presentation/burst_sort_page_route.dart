part of 'package:dis_saucisse_mobile/core/router/routes.dart';

@TypedGoRoute<BurstSortPageRoute>(path: '/tri', name: 'burstSort')
class BurstSortPageRoute extends GoRouteData with $BurstSortPageRoute {
  const BurstSortPageRoute({this.eventId, this.year, this.month});

  final String? eventId;
  final int? year;
  final int? month;

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider<BurstSortCubit>(
    create: (_) => BurstSortCubit(scope: burstSortQueryToScope((eventId: eventId, year: year, month: month)))..load(),
    child: const BurstSortScreen(),
  );
}
