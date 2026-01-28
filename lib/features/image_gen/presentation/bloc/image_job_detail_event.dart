import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_job_detail_event.freezed.dart';

@freezed
class ImageJobDetailEvent with _$ImageJobDetailEvent {
  const factory ImageJobDetailEvent.loadRequested(String id) = _LoadRequested;

  const factory ImageJobDetailEvent.refreshRequested() = _RefreshRequested;

  const factory ImageJobDetailEvent.deleteRequested(String id) =
      _DeleteRequested;
}
