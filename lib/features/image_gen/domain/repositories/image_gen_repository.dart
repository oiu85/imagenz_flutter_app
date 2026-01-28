import 'package:dartz/dartz.dart';
import '../entities/image_job.dart';
import '../entities/paginated_image_jobs.dart';

/// Repository contract for image generation.
abstract class ImageGenRepository {
  Future<Either<Exception, ImageJob>> createJob({
    required String prompt,
    required String size,
    required String quality,
  });

  Future<Either<Exception, ImageJob>> getJob(String id);

  Future<Either<Exception, PaginatedImageJobs>> listJobs({
    required int page,
    required int perPage,
  });

  Future<Either<Exception, Unit>> deleteJob(String id);
}
