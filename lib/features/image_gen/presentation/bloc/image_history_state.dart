import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/status/bloc_status.dart';
import '../../domain/entities/image_job.dart';

part 'image_history_state.freezed.dart';

@freezed
abstract class ImageHistoryState with _$ImageHistoryState {
  const factory ImageHistoryState({
    @Default(BlocStatus.initial()) BlocStatus status,
    @Default(<ImageJob>[]) List<ImageJob> jobs,
    String? errorMessage,
    @Default(1) int currentPage,
    @Default(false) bool hasReachedMax,
  }) = _ImageHistoryState;
}
