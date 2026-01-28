import 'package:dartz/dartz.dart';
import '../entities/image_job.dart';
import '../repositories/image_gen_repository.dart';

/// Fetches an image job by id.
class GetImageJobUseCase {
  final ImageGenRepository _repository;

  GetImageJobUseCase(this._repository);

  Future<Either<Exception, ImageJob>> call(String id) {
    return _repository.getJob(id);
  }
}
