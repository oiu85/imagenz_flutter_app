import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_job.freezed.dart';

/// Status of an image generation job.
enum ImageJobStatus {
  queued,
  processing,
  retrying,
  success,
  failed,
  blocked,
  limited,
}

/// Domain entity for image generation job.
@freezed
abstract class ImageJob with _$ImageJob {
  const factory ImageJob({
    required String id,
    required String userId,
    required String prompt,
    required String size,
    required String quality,
    required ImageJobStatus status,
    String? storedImageUrl,
    String? thumbUrl,
    int? errorCode,
    String? errorMessage,
    @Default(0) int attempts,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
  }) = _ImageJob;
}
