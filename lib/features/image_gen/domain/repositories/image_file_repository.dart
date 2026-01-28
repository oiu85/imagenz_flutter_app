import 'package:dartz/dartz.dart';

/// Repository contract for saving images locally.
abstract class ImageFileRepository {
  Future<Either<Exception, String>> saveImage({
    required String url,
    required String fileName,
  });
}
