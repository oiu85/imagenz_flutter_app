import 'package:dartz/dartz.dart';
import '../entities/paginated_image_jobs.dart';
import '../repositories/image_gen_repository.dart';

/// Lists image jobs with pagination.
class ListImageJobsUseCase {
  final ImageGenRepository _repository;

  ListImageJobsUseCase(this._repository);

  Future<Either<Exception, PaginatedImageJobs>> call({
    required int page,
    required int perPage,
  }) {
    return _repository.listJobs(page: page, perPage: perPage);
  }
}
