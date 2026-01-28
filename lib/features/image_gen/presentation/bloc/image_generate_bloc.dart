import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logging/logging.dart';
import '../../../../core/status/bloc_status.dart';
import '../../../../core/utils/clock.dart';
import '../../domain/entities/image_job.dart';
import '../../domain/usecases/create_image_job_use_case.dart';
import '../../domain/usecases/get_image_job_use_case.dart';
import 'image_generate_event.dart';
import 'image_generate_state.dart';

abstract class ImageGenerateBloc
    extends Bloc<ImageGenerateEvent, ImageGenerateState> {
  final CreateImageJobUseCase _createImageJob;
  final GetImageJobUseCase _getImageJob;
  final IClock _clock;
  final Logger _logger = Logger('ImageGenerateBloc');

  Timer? _pollTimer;
  DateTime? _pollStart;

  ImageGenerateBloc({
    required CreateImageJobUseCase createImageJob,
    required GetImageJobUseCase getImageJob,
    required IClock clock,
  })  : _createImageJob = createImageJob,
        _getImageJob = getImageJob,
        _clock = clock,
        super(const ImageGenerateState()) {
    on<ImageGenerateEvent>((event, emit) async {
      await event.when(
        submitted: (prompt, size, quality) => _onSubmitted(
          emit,
          prompt: prompt,
          size: size,
          quality: quality,
        ),
        pollTick: () => _onPollTick(emit),
        stopPolling: () async => _stopPolling(emit),
        clear: () async => _onClear(emit),
      );
    });
  }

  Future<void> _onSubmitted(
    Emitter<ImageGenerateState> emit, {
    required String prompt,
    required String size,
    required String quality,
  }) async {
    _safeEmit(emit, state.copyWith(status: const BlocStatus.loading()));

    final result = await _createImageJob(
      prompt: prompt,
      size: size,
      quality: quality,
    );

    result.fold(
      (error) {
        _safeEmit(
          emit,
          state.copyWith(
            status: BlocStatus.fail(error: error.toString()),
            errorMessage: error.toString(),
          ),
        );
      },
      (job) {
        _safeEmit(
          emit,
          state.copyWith(
            status: const BlocStatus.success(),
            job: job,
            errorMessage: null,
          ),
        );
        _startPolling(job, emit);
      },
    );
  }

  Future<void> _onPollTick(Emitter<ImageGenerateState> emit) async {
    final job = state.job;
    if (job == null || !state.isPolling) return;

    if (_pollStart != null) {
      final elapsed = _clock.now().difference(_pollStart!);
      if (elapsed.inSeconds >= 60) {
        _stopPolling(emit);
        return;
      }
    }

    final result = await _getImageJob(job.id);

    result.fold(
      (error) {
        _logger.warning('poll error: $error');
      },
      (updatedJob) {
        _safeEmit(emit, state.copyWith(job: updatedJob));
        if (_isTerminal(updatedJob.status)) {
          _stopPolling(emit);
        }
      },
    );
  }

  void _startPolling(ImageJob job, Emitter<ImageGenerateState> emit) {
    if (!_needsPolling(job.status)) return;

    _pollTimer?.cancel();
    _pollStart = _clock.now();
    _safeEmit(emit, state.copyWith(isPolling: true));

    _pollTimer = Timer.periodic(
      const Duration(seconds: 3),
      (_) => add(const ImageGenerateEvent.pollTick()),
    );
  }

  void _stopPolling(Emitter<ImageGenerateState> emit) {
    _pollTimer?.cancel();
    _pollStart = null;
    _safeEmit(emit, state.copyWith(isPolling: false));
  }

  void _onClear(Emitter<ImageGenerateState> emit) {
    _pollTimer?.cancel();
    _safeEmit(emit, const ImageGenerateState());
  }

  bool _needsPolling(ImageJobStatus status) {
    return status == ImageJobStatus.processing ||
        status == ImageJobStatus.queued ||
        status == ImageJobStatus.retrying;
  }

  bool _isTerminal(ImageJobStatus status) {
    return status == ImageJobStatus.success ||
        status == ImageJobStatus.failed ||
        status == ImageJobStatus.blocked ||
        status == ImageJobStatus.limited;
  }

  @override
  Future<void> close() {
    _pollTimer?.cancel();
    return super.close();
  }

  void _safeEmit(
    Emitter<ImageGenerateState> emit,
    ImageGenerateState newState,
  ) {
    if (emit.isDone) return;
    emit(newState);
  }
}

class ImageGenerateBlocImpl extends ImageGenerateBloc {
  ImageGenerateBlocImpl({
    required CreateImageJobUseCase createImageJob,
    required GetImageJobUseCase getImageJob,
    required IClock clock,
  }) : super(
          createImageJob: createImageJob,
          getImageJob: getImageJob,
          clock: clock,
        );
}
