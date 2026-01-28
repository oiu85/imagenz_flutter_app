import 'package:freezed_annotation/freezed_annotation.dart';
import 'image_job.dart';

part 'paginated_image_jobs.freezed.dart';

/// Domain entity for paginated image jobs.
@freezed
abstract class PaginatedImageJobs with _$PaginatedImageJobs {
  const factory PaginatedImageJobs({
    required List<ImageJob> items,
    required int total,
    required int perPage,
    required int currentPage,
    required int lastPage,
  }) = _PaginatedImageJobs;
}
