import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/status/bloc_status.dart';
import '../../domain/entities/image_job.dart';

part 'image_job_detail_state.freezed.dart';

@freezed
abstract class ImageJobDetailState with _$ImageJobDetailState {
  const factory ImageJobDetailState({
    @Default(BlocStatus.initial()) BlocStatus status,
    ImageJob? job,
    String? errorMessage,
  }) = _ImageJobDetailState;
}
