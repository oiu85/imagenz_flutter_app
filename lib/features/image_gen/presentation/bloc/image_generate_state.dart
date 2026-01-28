import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/status/bloc_status.dart';
import '../../domain/entities/image_job.dart';

part 'image_generate_state.freezed.dart';

@freezed
abstract class ImageGenerateState with _$ImageGenerateState {
  const factory ImageGenerateState({
    @Default(BlocStatus.initial()) BlocStatus status,
    ImageJob? job,
    String? errorMessage,
    @Default(false) bool isPolling,
  }) = _ImageGenerateState;
}
