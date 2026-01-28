import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/image_job.dart';

part 'image_job_model.freezed.dart';
part 'image_job_model.g.dart';

@freezed
abstract class ImageJobModel with _$ImageJobModel {
  const ImageJobModel._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory ImageJobModel({
    required String id,
    required String userId,
    required String prompt,
    required String size,
    required String quality,
    required String status,
    String? storedImageUrl,
    String? thumbUrl,
    int? errorCode,
    String? errorMessage,
    @Default(0) int attempts,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
  }) = _ImageJobModel;

  factory ImageJobModel.fromJson(Map<String, dynamic> json) =>
      _$ImageJobModelFromJson(json);

  ImageJob toEntity() => ImageJob(
        id: id,
        userId: userId,
        prompt: prompt,
        size: size,
        quality: quality,
        status: _statusFromString(status),
        storedImageUrl: storedImageUrl,
        thumbUrl: thumbUrl,
        errorCode: errorCode,
        errorMessage: errorMessage,
        attempts: attempts,
        createdAt: createdAt,
        updatedAt: updatedAt,
        completedAt: completedAt,
      );

  static ImageJobStatus _statusFromString(String raw) {
    switch (raw.toLowerCase()) {
      case 'processing':
        return ImageJobStatus.processing;
      case 'retrying':
        return ImageJobStatus.retrying;
      case 'success':
        return ImageJobStatus.success;
      case 'failed':
        return ImageJobStatus.failed;
      case 'blocked':
        return ImageJobStatus.blocked;
      case 'limited':
        return ImageJobStatus.limited;
      case 'queued':
      default:
        return ImageJobStatus.queued;
    }
  }
}
