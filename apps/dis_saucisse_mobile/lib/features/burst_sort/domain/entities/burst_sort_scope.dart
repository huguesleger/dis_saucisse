import 'package:dis_saucisse_mobile/features/photo_events/domain/entities/event_id.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_month.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class BurstSortScope {
  const BurstSortScope();
}

final class BurstSortAllEvents extends BurstSortScope {
  const BurstSortAllEvents();
}

final class BurstSortMonth extends BurstSortScope {
  const BurstSortMonth(this.month);

  final PhotoMonth month;
}

final class BurstSortEvent extends BurstSortScope {
  const BurstSortEvent(this.eventId);

  final EventId eventId;
}
