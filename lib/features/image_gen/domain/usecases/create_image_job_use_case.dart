import 'package:dartz/dartz.dart';
import '../entities/image_job.dart';
import '../repositories/image_gen_repository.dart';

/// Creates an image generation job.
class CreateImageJobUseCase {
  final ImageGenRepository _repository;

  CreateImageJobUseCase(this._repository);

  Future<Either<Exception, ImageJob>> call({
    required String prompt,
    required String size,
    required String quality,
  }) {
    return _repository.createJob(
      prompt: prompt,
      size: size,
      quality: quality,
    );
  }
}
