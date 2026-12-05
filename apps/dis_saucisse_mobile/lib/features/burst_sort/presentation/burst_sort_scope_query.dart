import 'package:dis_saucisse_mobile/features/burst_sort/domain/entities/burst_sort_scope.dart';
import 'package:dis_saucisse_mobile/features/photo_events/domain/entities/event_id.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:fpdart/fpdart.dart';

typedef BurstSortQuery = ({String? eventId, int? year, int? month});

BurstSortScope burstSortQueryToScope(BurstSortQuery query) => Option<String>.fromNullable(query.eventId).match(
  () => Option<int>.fromNullable(query.year)
      .flatMap(
        (int year) => Option<int>.fromNullable(query.month).map((int month) => PhotoMonth(year: year, month: month)),
      )
      .match<BurstSortScope>(() => const BurstSortAllEvents(), BurstSortMonth.new),
  (String id) => BurstSortEvent(EventId(id)),
);

BurstSortQuery burstSortScopeToQuery(BurstSortScope scope) => switch (scope) {
  BurstSortAllEvents() => (eventId: null, year: null, month: null),
  BurstSortMonth(:final PhotoMonth month) => (eventId: null, year: month.year, month: month.month),
  BurstSortEvent(:final EventId eventId) => (eventId: eventId.value, year: null, month: null),
};
