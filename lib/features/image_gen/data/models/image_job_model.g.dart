// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_job_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImageJobModel _$ImageJobModelFromJson(Map<String, dynamic> json) =>
    _ImageJobModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      prompt: json['prompt'] as String,
      size: json['size'] as String,
      quality: json['quality'] as String,
      status: json['status'] as String,
      storedImageUrl: json['stored_image_url'] as String?,
      thumbUrl: json['thumb_url'] as String?,
      errorCode: (json['error_code'] as num?)?.toInt(),
      errorMessage: json['error_message'] as String?,
      attempts: (json['attempts'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
    );

Map<String, dynamic> _$ImageJobModelToJson(_ImageJobModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'prompt': instance.prompt,
      'size': instance.size,
      'quality': instance.quality,
      'status': instance.status,
      'stored_image_url': instance.storedImageUrl,
      'thumb_url': instance.thumbUrl,
      'error_code': instance.errorCode,
      'error_message': instance.errorMessage,
      'attempts': instance.attempts,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
    };
