import 'package:dartz/dartz.dart';
import '../repositories/image_file_repository.dart';

/// Saves an image to local storage.
class SaveImageUseCase {
  final ImageFileRepository _repository;

  SaveImageUseCase(this._repository);

  Future<Either<Exception, String>> call({
    required String url,
    required String fileName,
  }) {
    return _repository.saveImage(url: url, fileName: fileName);
  }
}
