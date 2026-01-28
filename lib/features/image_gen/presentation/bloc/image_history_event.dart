import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_history_event.freezed.dart';

@freezed
class ImageHistoryEvent with _$ImageHistoryEvent {
  const factory ImageHistoryEvent.loadRequested() = _LoadRequested;

  const factory ImageHistoryEvent.loadMoreRequested() = _LoadMoreRequested;

  const factory ImageHistoryEvent.refreshRequested() = _RefreshRequested;

  const factory ImageHistoryEvent.deleteRequested(String id) = _DeleteRequested;
}
