import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_generate_event.freezed.dart';

@freezed
class ImageGenerateEvent with _$ImageGenerateEvent {
  const factory ImageGenerateEvent.submitted({
    required String prompt,
    required String size,
    required String quality,
  }) = _Submitted;

  const factory ImageGenerateEvent.pollTick() = _PollTick;

  const factory ImageGenerateEvent.stopPolling() = _StopPolling;

  const factory ImageGenerateEvent.clear() = _Clear;
}
