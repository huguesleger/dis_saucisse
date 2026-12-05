import 'package:dis_saucisse_mobile/features/burst_sort/domain/entities/burst_sort_scope.dart';
import 'package:dis_saucisse_mobile/features/burst_sort/presentation/burst_sort_scope_query.dart';
import 'package:dis_saucisse_mobile/features/photo_events/domain/entities/event_id.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sorts every event without a query', () {
    expect(burstSortQueryToScope((eventId: null, year: null, month: null)), isA<BurstSortAllEvents>());
  });

  test('sorts the selected month', () {
    expect(
      burstSortQueryToScope((eventId: null, year: 2026, month: 11)),
      isA<BurstSortMonth>().having(
        (BurstSortMonth s) => s.month,
        'month',
        const PhotoMonth(year: 2026, month: 11),
      ),
    );
  });

  test('ignores a month without its year', () {
    expect(burstSortQueryToScope((eventId: null, year: null, month: 11)), isA<BurstSortAllEvents>());
  });

  test('sorts the requested event', () {
    expect(
      burstSortQueryToScope((eventId: 'cake', year: null, month: null)),
      isA<BurstSortEvent>().having((BurstSortEvent s) => s.eventId, 'event', const EventId('cake')),
    );
  });

  test('turns each scope into a query and back', () {
    const List<BurstSortScope> scopes = <BurstSortScope>[
      BurstSortAllEvents(),
      BurstSortMonth(PhotoMonth(year: 2026, month: 11)),
      BurstSortEvent(EventId('cake')),
    ];
    expect(
      scopes.map((BurstSortScope scope) => burstSortQueryToScope(burstSortScopeToQuery(scope))).toList(),
      <Matcher>[
        isA<BurstSortAllEvents>(),
        isA<BurstSortMonth>().having(
          (BurstSortMonth s) => s.month,
          'month',
          const PhotoMonth(year: 2026, month: 11),
        ),
        isA<BurstSortEvent>().having((BurstSortEvent s) => s.eventId, 'event', const EventId('cake')),
      ],
    );
  });
}
