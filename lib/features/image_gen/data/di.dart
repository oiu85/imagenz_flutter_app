import 'package:get_it/get_it.dart';
import 'package:logging/logging.dart';
import 'package:magenZ/core/storage/app_storage_service.dart';
import '../domain/repositories/image_file_repository.dart';
import '../domain/repositories/image_gen_repository.dart';
import '../domain/usecases/create_image_job_use_case.dart';
import '../domain/usecases/delete_image_job_use_case.dart';
import '../domain/usecases/get_image_job_use_case.dart';
import '../domain/usecases/list_image_jobs_use_case.dart';
import '../domain/usecases/save_image_use_case.dart';
import '../presentation/bloc/image_generate_bloc.dart';
import '../presentation/bloc/image_history_bloc.dart';
import '../presentation/bloc/image_job_detail_bloc.dart';
import 'models/image_job_model.dart';
import 'repositories/image_gen_repository_impl.dart';
import 'repositories/image_file_repository_impl.dart';
import 'repositories/lru_cache.dart';
import 'services/image_gen_remote_data_source.dart';
import 'services/image_file_service.dart';
import 'services/retry_executor.dart';

/// Registers image generation feature dependencies.
void registerImageGenDependencies(GetIt sl) {
  Logger.root.level = Level.INFO;
  Logger.root.onRecord.listen((record) {
    // Log via dart:developer integration handled globally if needed.
  });

  sl.registerLazySingleton(() => ImageGenRemoteDataSource(sl()));
  sl.registerLazySingleton(() => ImageFileService(sl()));
  sl.registerLazySingleton(() => RetryExecutor());
  sl.registerLazySingleton(() => LruCache<String, ImageJobModel>(100));

  sl.registerLazySingleton<ImageGenRepository>(
    () => ImageGenRepositoryImpl(
      sl<ImageGenRemoteDataSource>(),
      sl<AppStorageService>(),
      sl<RetryExecutor>(),
      sl<LruCache<String, ImageJobModel>>(),
    ),
  );
  sl.registerLazySingleton<ImageFileRepository>(
    () => ImageFileRepositoryImpl(sl<ImageFileService>()),
  );

  sl.registerLazySingleton(() => CreateImageJobUseCase(sl()));
  sl.registerLazySingleton(() => GetImageJobUseCase(sl()));
  sl.registerLazySingleton(() => ListImageJobsUseCase(sl()));
  sl.registerLazySingleton(() => DeleteImageJobUseCase(sl()));
  sl.registerLazySingleton(() => SaveImageUseCase(sl()));

  sl.registerFactory<ImageGenerateBloc>(
    () => ImageGenerateBlocImpl(
      createImageJob: sl(),
      getImageJob: sl(),
      clock: sl(),
    ),
  );
  sl.registerFactory(
    () => ImageHistoryBloc(
      listImageJobs: sl(),
      deleteImageJob: sl(),
    ),
  );
  sl.registerFactory(
    () => ImageJobDetailBloc(
      getImageJob: sl(),
      deleteImageJob: sl(),
      clock: sl(),
    ),
  );
}
