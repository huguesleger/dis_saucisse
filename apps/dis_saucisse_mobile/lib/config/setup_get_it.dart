import 'package:dis_saucisse_mobile/core/database/app_database.dart';
import 'package:dis_saucisse_mobile/features/burst_sort/data/data_sources/drift_photo_decision_data_source.dart';
import 'package:dis_saucisse_mobile/features/burst_sort/data/data_sources/photo_decision_data_source.dart';
import 'package:dis_saucisse_mobile/features/burst_sort/data/repositories/photo_decision_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/burst_sort/domain/photo_decision_repository.dart';
import 'package:dis_saucisse_mobile/features/free_space/data/data_sources/photo_deletion_data_source.dart';
import 'package:dis_saucisse_mobile/features/free_space/data/repositories/free_space_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/free_space/domain/free_space_repository.dart';
import 'package:dis_saucisse_mobile/features/home/data/data_sources/selected_month_data_source.dart';
import 'package:dis_saucisse_mobile/features/home/data/data_sources/shared_preferences_selected_month_data_source.dart';
import 'package:dis_saucisse_mobile/features/home/data/repositories/selected_month_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/home/domain/selected_month_repository.dart';
import 'package:dis_saucisse_mobile/features/memories/data/data_sources/selected_year_data_source.dart';
import 'package:dis_saucisse_mobile/features/memories/data/data_sources/sent_photo_history_data_source.dart';
import 'package:dis_saucisse_mobile/features/memories/data/data_sources/shared_preferences_selected_year_data_source.dart';
import 'package:dis_saucisse_mobile/features/memories/data/repositories/memories_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/memories/data/repositories/selected_year_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/memories/domain/memories_repository.dart';
import 'package:dis_saucisse_mobile/features/memories/domain/selected_year_repository.dart';
import 'package:dis_saucisse_mobile/features/pairing/data/data_sources/computer_discovery_data_source.dart';
import 'package:dis_saucisse_mobile/features/pairing/data/data_sources/pairing_api_data_source.dart';
import 'package:dis_saucisse_mobile/features/pairing/data/data_sources/pairing_storage_data_source.dart';
import 'package:dis_saucisse_mobile/features/pairing/data/data_sources/qr_image_data_source.dart';
import 'package:dis_saucisse_mobile/features/pairing/data/repositories/pairing_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/pairing/domain/pairing_repository.dart';
import 'package:dis_saucisse_mobile/features/photo_events/data/data_sources/event_boundary_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_events/data/data_sources/event_name_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_events/data/data_sources/shared_preferences_event_boundary_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_events/data/data_sources/shared_preferences_event_name_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_events/data/repositories/event_boundary_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/photo_events/data/repositories/event_name_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/photo_events/domain/event_boundary_repository.dart';
import 'package:dis_saucisse_mobile/features/photo_events/domain/event_name_repository.dart';
import 'package:dis_saucisse_mobile/features/photo_library/data/data_sources/ignored_origins_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_library/data/data_sources/photo_library_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_library/data/data_sources/photo_manager_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_library/data/data_sources/shared_preferences_sorting_start_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_library/data/data_sources/sorting_start_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_library/data/repositories/ignored_origins_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/photo_library/data/repositories/photo_library_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/photo_library/data/repositories/sorting_start_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/ignored_origins_repository.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/photo_library_repository.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/sorting_start_repository.dart';
import 'package:dis_saucisse_mobile/features/photo_quality/data/data_sources/photo_analysis_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_quality/data/data_sources/photo_quality_data_source.dart';
import 'package:dis_saucisse_mobile/features/photo_quality/data/repositories/photo_quality_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/photo_quality/domain/photo_quality_repository.dart';
import 'package:dis_saucisse_mobile/features/transfer/data/data_sources/heic_converter_data_source.dart';
import 'package:dis_saucisse_mobile/features/transfer/data/data_sources/photo_file_data_source.dart';
import 'package:dis_saucisse_mobile/features/transfer/data/data_sources/sent_photo_data_source.dart';
import 'package:dis_saucisse_mobile/features/transfer/data/data_sources/transfer_api_data_source.dart';
import 'package:dis_saucisse_mobile/features/transfer/data/repositories/transfer_repository_impl.dart';
import 'package:dis_saucisse_mobile/features/transfer/domain/transfer_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

void configureDependencies() => getIt
  ..registerLazySingleton<PhotoLibraryDataSource>(PhotoManagerDataSource.new)
  ..registerLazySingleton<SortingStartDataSource>(
    () => SharedPreferencesSortingStartDataSource(SharedPreferencesAsync()),
  )
  ..registerLazySingleton<PhotoLibraryRepository>(() => PhotoLibraryRepositoryImpl(getIt.get()))
  ..registerLazySingleton<SortingStartRepository>(() => SortingStartRepositoryImpl(getIt.get()))
  ..registerLazySingleton<SelectedMonthDataSource>(
    () => SharedPreferencesSelectedMonthDataSource(SharedPreferencesAsync()),
  )
  ..registerLazySingleton<SelectedMonthRepository>(() => SelectedMonthRepositoryImpl(getIt.get()))
  ..registerLazySingleton<IgnoredOriginsDataSource>(() => IgnoredOriginsDataSource(SharedPreferencesAsync()))
  ..registerLazySingleton<IgnoredOriginsRepository>(() => IgnoredOriginsRepositoryImpl(getIt.get()))
  ..registerLazySingleton<EventNameDataSource>(() => SharedPreferencesEventNameDataSource(SharedPreferencesAsync()))
  ..registerLazySingleton<EventNameRepository>(() => EventNameRepositoryImpl(getIt.get()))
  ..registerLazySingleton<EventBoundaryDataSource>(
    () => SharedPreferencesEventBoundaryDataSource(SharedPreferencesAsync()),
  )
  ..registerLazySingleton<EventBoundaryRepository>(() => EventBoundaryRepositoryImpl(getIt.get()))
  ..registerLazySingleton<AppDatabase>(AppDatabase.new)
  ..registerLazySingleton<PhotoDecisionDataSource>(() => DriftPhotoDecisionDataSource(getIt.get()))
  ..registerLazySingleton<PhotoDecisionRepository>(() => PhotoDecisionRepositoryImpl(getIt.get()))
  ..registerLazySingleton<PairingApiDataSource>(PairingApiDataSource.new)
  ..registerLazySingleton<PairingStorageDataSource>(() => PairingStorageDataSource(SharedPreferencesAsync()))
  ..registerLazySingleton<QrImageDataSource>(QrImageDataSource.new)
  ..registerLazySingleton<ComputerDiscoveryDataSource>(ComputerDiscoveryDataSource.new)
  ..registerLazySingleton<PairingRepository>(
    () => PairingRepositoryImpl(
      api: getIt.get(),
      storage: getIt.get(),
      qrImages: getIt.get(),
      discovery: getIt.get(),
    ),
  )
  ..registerLazySingleton<TransferApiDataSource>(TransferApiDataSource.new)
  ..registerLazySingleton<HeicConverterDataSource>(HeicConverterDataSource.new)
  ..registerLazySingleton<PhotoFileDataSource>(() => PhotoFileDataSource(getIt.get()))
  ..registerLazySingleton<SentPhotoDataSource>(() => SentPhotoDataSource(getIt.get()))
  ..registerLazySingleton<TransferRepository>(
    () => TransferRepositoryImpl(api: getIt.get(), files: getIt.get(), sentPhotos: getIt.get(), pairing: getIt.get()),
  )
  ..registerLazySingleton<PhotoDeletionDataSource>(PhotoDeletionDataSource.new)
  ..registerLazySingleton<FreeSpaceRepository>(
    () => FreeSpaceRepositoryImpl(sentPhotos: getIt.get(), deletion: getIt.get()),
  )
  ..registerLazySingleton<SentPhotoHistoryDataSource>(() => SentPhotoHistoryDataSource(getIt.get()))
  ..registerLazySingleton<MemoriesRepository>(() => MemoriesRepositoryImpl(getIt.get()))
  ..registerLazySingleton<SelectedYearDataSource>(
    () => SharedPreferencesSelectedYearDataSource(SharedPreferencesAsync()),
  )
  ..registerLazySingleton<SelectedYearRepository>(() => SelectedYearRepositoryImpl(getIt.get()))
  ..registerLazySingleton<PhotoQualityDataSource>(() => PhotoQualityDataSource(getIt.get()))
  ..registerLazySingleton<PhotoAnalysisDataSource>(PhotoAnalysisDataSource.new)
  ..registerLazySingleton<PhotoQualityRepository>(
    () => PhotoQualityRepositoryImpl(storage: getIt.get(), analysis: getIt.get()),
  );
