import 'package:dartz/dartz.dart';
import 'package:logging/logging.dart';
import '../../domain/repositories/image_file_repository.dart';
import '../services/image_file_service.dart';

class ImageFileRepositoryImpl implements ImageFileRepository {
  final ImageFileService _service;
  final Logger _logger = Logger('ImageFileRepository');

  ImageFileRepositoryImpl(this._service);

  @override
  Future<Either<Exception, String>> saveImage({
    required String url,
    required String fileName,
  }) async {
    try {
      final path = await _service.saveImage(url: url, fileName: fileName);
      return Right(path);
    } catch (e) {
      _logger.warning('saveImage error: $e');
      return Left(Exception(e.toString()));
    }
  }
}
