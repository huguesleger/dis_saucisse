import 'package:core/core.dart';
import 'package:core_ui/core_ui.dart';
import 'package:dis_saucisse_mobile/config/setup_get_it.dart';
import 'package:dis_saucisse_mobile/features/memories/domain/entities/memory_month.dart';
import 'package:dis_saucisse_mobile/features/memories/domain/entities/sent_photo_record.dart';
import 'package:dis_saucisse_mobile/features/memories/domain/memories_repository.dart';
import 'package:dis_saucisse_mobile/features/memories/domain/rules/memory_months.dart';
import 'package:dis_saucisse_mobile/features/memories/domain/selected_year_repository.dart';
import 'package:dis_saucisse_mobile/features/photo_events/domain/entities/event_library.dart';
import 'package:dis_saucisse_mobile/features/photo_events/domain/entities/photo_event.dart';
import 'package:dis_saucisse_mobile/features/photo_events/domain/use_cases/event_library_load.dart';
import 'package:dis_saucisse_mobile/features/photo_events/domain/use_cases/load_event_library.dart';
import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';

part 'memories_state.dart';

class MemoriesCubit extends SafeCubit<MemoriesState> {
  MemoriesCubit({
    MemoriesRepository? memoriesRepository,
    LoadEventLibrary? loadEventLibrary,
    SelectedYearRepository? selectedYearRepository,
    Duration? minimalLoading,
  }) : _memoriesRepository = memoriesRepository ?? getIt.get<MemoriesRepository>(),
       _selectedYearRepository = selectedYearRepository ?? getIt.get<SelectedYearRepository>(),
       _loadEventLibrary = loadEventLibrary ?? LoadEventLibrary(),
       _minimalLoading = minimalLoading ?? DsSkeletonizer.minDuration,
       super(const MemoriesLoading());

  final MemoriesRepository _memoriesRepository;
  final LoadEventLibrary _loadEventLibrary;
  final SelectedYearRepository _selectedYearRepository;
  final Duration _minimalLoading;

  Future<void> load() {
    final TaskEither<AppFailure, Option<int>> selectedYear = switch (state) {
      MemoriesLoaded(:final Option<int> selectedYear) => TaskEither<AppFailure, Option<int>>.right(selectedYear),
      MemoriesLoading() || MemoriesFailed() => _selectedYearRepository.loadSelectedYear().orElse(
        (AppFailure _) => TaskEither<AppFailure, Option<int>>.right(none()),
      ),
    };
    final Duration minimalDelay = switch (state) {
      MemoriesLoaded() => Duration.zero,
      MemoriesLoading() || MemoriesFailed() => _minimalLoading,
    };
    if (state is MemoriesFailed) emit(const MemoriesLoading());
    return TaskEither<AppFailure, MemoriesLoaded>.Do(($) async {
      final List<SentPhotoRecord> sent = await $(_memoriesRepository.loadSentPhotos());
      final List<PhotoEvent> events = await $(_loadEventLibrary().map(_eventsOf));
      final List<MemoryMonth> months = memoryMonthsNewestFirst(sent, events);
      return MemoriesLoaded(months: months, selectedYear: _keptYear(months, await $(selectedYear)));
    }).withMinimalDelay(minimalDelay).match(MemoriesFailed.new, identity).map(emit).run();
  }

  Future<void> selectYear(Option<int> year) => switch (state) {
    final MemoriesLoaded loaded => _select(loaded, year),
    MemoriesLoading() || MemoriesFailed() => Future<void>.value(),
  };

  Future<void> _select(MemoriesLoaded loaded, Option<int> year) {
    emit(MemoriesLoaded(months: loaded.months, selectedYear: year));
    return _selectedYearRepository.saveSelectedYear(year).run();
  }

  List<PhotoEvent> _eventsOf(EventLibraryLoad load) => switch (load) {
    EventLibraryLoaded(:final EventLibrary library) => library.events,
    EventLibraryNeedsSortingStart() || EventLibraryAccessDenied() => <PhotoEvent>[],
  };

  Option<int> _keptYear(List<MemoryMonth> months, Option<int> year) =>
      year.filter((int selected) => memoryYearsNewestFirst(months).contains(selected));
}
