import 'package:dartz/dartz.dart';
import '../repositories/image_gen_repository.dart';

/// Deletes an image job.
class DeleteImageJobUseCase {
  final ImageGenRepository _repository;

  DeleteImageJobUseCase(this._repository);

  Future<Either<Exception, Unit>> call(String id) {
    return _repository.deleteJob(id);
  }
}
