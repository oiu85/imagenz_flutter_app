import 'package:dartz/dartz.dart';
import 'package:logging/logging.dart';
import '../../../../core/storage/app_storage_service.dart';
import '../../domain/entities/image_job.dart';
import '../../domain/entities/paginated_image_jobs.dart';
import '../../domain/repositories/image_gen_repository.dart';
import '../models/image_job_model.dart';
import '../models/paginated_image_jobs_model.dart';
import '../services/image_gen_remote_data_source.dart';
import '../services/retry_executor.dart';
import 'lru_cache.dart';
import 'stale_result_exception.dart';

class ImageGenRepositoryImpl implements ImageGenRepository {
  final ImageGenRemoteDataSource _remote;
  final AppStorageService _storage;
  final RetryExecutor _retry;
  final Logger _logger = Logger('ImageGenRepository');
  final LruCache<String, ImageJobModel> _cache;

  int _listToken = 0;
  int _detailToken = 0;
  PaginatedImageJobsModel? _lastList;

  ImageGenRepositoryImpl(
    this._remote,
    this._storage,
    this._retry,
    this._cache,
  );

  @override
  Future<Either<Exception, ImageJob>> createJob({
    required String prompt,
    required String size,
    required String quality,
  }) async {
    try {
      final userId = await _storage.getImageGenUserId();
      final model = await _remote.createJob(
        prompt: prompt,
        size: size,
        quality: quality,
        userId: userId,
      );

      await _storage.setImageGenUserId(model.userId);
      _cache.put(model.id, model);

      return Right(model.toEntity());
    } catch (e) {
      _logger.warning('createJob error: $e');
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, ImageJob>> getJob(String id) async {
    final token = ++_detailToken;
    try {
      final userId = await _requireUserId();
      final model = await _retry.execute(
        () => _remote.fetchJob(id: id, userId: userId),
      );

      if (token != _detailToken) {
        throw StaleResultException();
      }

      _cache.put(id, model);
      return Right(model.toEntity());
    } catch (e) {
      if (e is StaleResultException) {
        final cached = _cache.get(id);
        if (cached != null) {
          return Right(cached.toEntity());
        }
        return Left(Exception(e.toString()));
      }

      final cached = _cache.get(id);
      if (cached != null) {
        return Right(cached.toEntity());
      }

      _logger.warning('getJob error: $e');
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, PaginatedImageJobs>> listJobs({
    required int page,
    required int perPage,
  }) async {
    final token = ++_listToken;
    try {
      final userId = await _requireUserId();
      final model = await _retry.execute(
        () => _remote.listJobs(
          userId: userId,
          page: page,
          perPage: perPage,
        ),
      );

      if (token != _listToken) {
        throw StaleResultException();
      }

      _lastList = model;
      for (final item in model.data) {
        _cache.put(item.id, item);
      }

      return Right(model.toEntity());
    } catch (e) {
      if (e is StaleResultException) {
        if (_lastList != null) {
          return Right(_lastList!.toEntity());
        }
        return Left(Exception(e.toString()));
      }

      _logger.warning('listJobs error: $e');
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, Unit>> deleteJob(String id) async {
    try {
      final userId = await _requireUserId();
      await _remote.deleteJob(id: id, userId: userId);
      return const Right(unit);
    } catch (e) {
      _logger.warning('deleteJob error: $e');
      return Left(Exception(e.toString()));
    }
  }

  Future<String> _requireUserId() async {
    final userId = await _storage.getImageGenUserId();
    if (userId == null || userId.isEmpty) {
      throw Exception('User id is not initialized.');
    }
    return userId;
  }
}
