import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logging/logging.dart';
import '../../../../core/status/bloc_status.dart';
import '../../../../core/utils/clock.dart';
import '../../domain/usecases/delete_image_job_use_case.dart';
import '../../domain/usecases/get_image_job_use_case.dart';
import 'image_job_detail_event.dart';
import 'image_job_detail_state.dart';

class ImageJobDetailBloc
    extends Bloc<ImageJobDetailEvent, ImageJobDetailState> {
  final GetImageJobUseCase _getImageJob;
  final DeleteImageJobUseCase _deleteImageJob;
  final IClock _clock;
  final Logger _logger = Logger('ImageJobDetailBloc');

  String? _currentId;

  ImageJobDetailBloc({
    required GetImageJobUseCase getImageJob,
    required DeleteImageJobUseCase deleteImageJob,
    required IClock clock,
  })  : _getImageJob = getImageJob,
        _deleteImageJob = deleteImageJob,
        _clock = clock,
        super(const ImageJobDetailState()) {
    on<ImageJobDetailEvent>((event, emit) async {
      await event.when(
        loadRequested: (id) => _load(id, emit),
        refreshRequested: () => _refresh(emit),
        deleteRequested: (id) => _delete(id, emit),
      );
    });
  }

  Future<void> _load(String id, Emitter<ImageJobDetailState> emit) async {
    _currentId = id;
    emit(state.copyWith(status: const BlocStatus.loading()));

    final result = await _getImageJob(id);

    result.fold(
      (error) => emit(state.copyWith(
        status: BlocStatus.fail(error: error.toString()),
        errorMessage: error.toString(),
      )),
      (job) => emit(state.copyWith(
        status: const BlocStatus.success(),
        job: job,
        errorMessage: null,
      )),
    );
  }

  Future<void> _refresh(Emitter<ImageJobDetailState> emit) async {
    final id = _currentId;
    if (id == null) return;
    await _load(id, emit);
  }

  Future<void> _delete(String id, Emitter<ImageJobDetailState> emit) async {
    final result = await _deleteImageJob(id);

    result.fold(
      (error) => _logger.warning('delete failed: $error'),
      (_) {
        emit(state.copyWith(
          status: const BlocStatus.success(),
          job: null,
        ));
      },
    );
  }

  String formatTimestamp(DateTime? value) {
    if (value == null) return '';
    final now = _clock.now();
    final difference = now.difference(value);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    }
    if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    }
    return '${difference.inDays}d ago';
  }
}
