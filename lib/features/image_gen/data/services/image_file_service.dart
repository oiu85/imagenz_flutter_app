import 'dart:io';
import 'package:logging/logging.dart';
import 'package:path_provider/path_provider.dart';
import '../../../../core/network/network_client.dart';

/// Service for downloading and saving images.
class ImageFileService {
  final NetworkClient _client;
  final Logger _logger = Logger('ImageFileService');

  ImageFileService(this._client);

  Future<String> saveImage({
    required String url,
    required String fileName,
  }) async {
    final result = await _client.getBytes(url);

    return result.fold(
      (failure) {
        _logger.warning('saveImage failed: ${failure.message}');
        throw Exception(failure.message);
      },
      (response) async {
        final bytes = response.data;
        if (bytes == null || bytes.isEmpty) {
          throw Exception('Empty image data.');
        }

        final dir = await getApplicationDocumentsDirectory();
        final file = File('${dir.path}/$fileName');
        await file.writeAsBytes(bytes, flush: true);
        return file.path;
      },
    );
  }
}
