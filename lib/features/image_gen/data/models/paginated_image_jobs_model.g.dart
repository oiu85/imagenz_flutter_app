// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_image_jobs_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaginatedImageJobsModel _$PaginatedImageJobsModelFromJson(
  Map<String, dynamic> json,
) => _PaginatedImageJobsModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => ImageJobModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: PaginationMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PaginatedImageJobsModelToJson(
  _PaginatedImageJobsModel instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};
