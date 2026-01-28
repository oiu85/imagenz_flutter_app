import 'package:logging/logging.dart';
import '../../../../config/api_config.dart';
import '../../../../core/network/network_client.dart';
import '../models/image_job_model.dart';
import '../models/paginated_image_jobs_model.dart';

/// Remote data source for image generation APIs.
class ImageGenRemoteDataSource {
  final NetworkClient _client;
  final Logger _logger = Logger('ImageGenRemoteDataSource');

  ImageGenRemoteDataSource(this._client);

  Future<ImageJobModel> createJob({
    required String prompt,
    required String size,
    required String quality,
    String? userId,
  }) async {
    final payload = <String, dynamic>{
      'prompt': prompt,
      'size': size,
      'quality': quality,
      if (userId != null) 'user_id': userId,
    };

    final result = await _client.post(ApiConfig.imageJobs, data: payload);

    return result.fold(
      (failure) {
        _logger.warning('createJob failed: ${failure.message}');
        throw Exception(failure.message);
      },
      (response) => ImageJobModel.fromJson(
        (response.data as Map<String, dynamic>),
      ),
    );
  }

  Future<ImageJobModel> fetchJob({
    required String id,
    required String userId,
  }) async {
    final result = await _client.get(
      ApiConfig.imageJobDetail(id),
      queryParameters: {'user_id': userId},
    );

    return result.fold(
      (failure) {
        _logger.warning('fetchJob failed: ${failure.message}');
        throw Exception(failure.message);
      },
      (response) => ImageJobModel.fromJson(
        (response.data as Map<String, dynamic>),
      ),
    );
  }

  Future<PaginatedImageJobsModel> listJobs({
    required String userId,
    required int page,
    required int perPage,
  }) async {
    final result = await _client.get(
      ApiConfig.imageJobs,
      queryParameters: {
        'user_id': userId,
        'page': page,
        'per_page': perPage,
      },
    );

    return result.fold(
      (failure) {
        _logger.warning('listJobs failed: ${failure.message}');
        throw Exception(failure.message);
      },
      (response) => PaginatedImageJobsModel.fromJson(
        (response.data as Map<String, dynamic>),
      ),
    );
  }

  Future<void> deleteJob({
    required String id,
    required String userId,
  }) async {
    final result = await _client.delete(
      ApiConfig.imageJobDetail(id),
      queryParameters: {'user_id': userId},
    );

    return result.fold(
      (failure) {
        _logger.warning('deleteJob failed: ${failure.message}');
        throw Exception(failure.message);
      },
      (_) => null,
    );
  }
}
