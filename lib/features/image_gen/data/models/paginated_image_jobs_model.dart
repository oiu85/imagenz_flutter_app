import 'package:freezed_annotation/freezed_annotation.dart';
import 'image_job_model.dart';
import 'pagination_meta_model.dart';
import '../../domain/entities/paginated_image_jobs.dart';

part 'paginated_image_jobs_model.freezed.dart';
part 'paginated_image_jobs_model.g.dart';

@freezed
abstract class PaginatedImageJobsModel with _$PaginatedImageJobsModel {
  const PaginatedImageJobsModel._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory PaginatedImageJobsModel({
    required List<ImageJobModel> data,
    required PaginationMetaModel meta,
  }) = _PaginatedImageJobsModel;

  factory PaginatedImageJobsModel.fromJson(Map<String, dynamic> json) =>
      _$PaginatedImageJobsModelFromJson(json);

  PaginatedImageJobs toEntity() => PaginatedImageJobs(
        items: data.map((model) => model.toEntity()).toList(),
        total: meta.total,
        perPage: meta.perPage,
        currentPage: meta.currentPage,
        lastPage: meta.lastPage,
      );
}
