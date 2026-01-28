import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logging/logging.dart';
import '../../../../core/status/bloc_status.dart';
import '../../domain/entities/image_job.dart';
import '../../domain/usecases/delete_image_job_use_case.dart';
import '../../domain/usecases/list_image_jobs_use_case.dart';
import 'image_history_event.dart';
import 'image_history_state.dart';

class ImageHistoryBloc extends Bloc<ImageHistoryEvent, ImageHistoryState> {
  final ListImageJobsUseCase _listImageJobs;
  final DeleteImageJobUseCase _deleteImageJob;
  final Logger _logger = Logger('ImageHistoryBloc');

  ImageHistoryBloc({
    required ListImageJobsUseCase listImageJobs,
    required DeleteImageJobUseCase deleteImageJob,
  })  : _listImageJobs = listImageJobs,
        _deleteImageJob = deleteImageJob,
        super(const ImageHistoryState()) {
    on<ImageHistoryEvent>((event, emit) async {
      await event.when(
        loadRequested: () => _loadFirstPage(emit),
        loadMoreRequested: () => _loadMore(emit),
        refreshRequested: () => _refresh(emit),
        deleteRequested: (id) => _delete(id, emit),
      );
    });
  }

  Future<void> _loadFirstPage(Emitter<ImageHistoryState> emit) async {
    emit(state.copyWith(status: const BlocStatus.loading()));

    final result = await _listImageJobs(page: 1, perPage: 20);

    result.fold(
      (error) => emit(state.copyWith(
        status: BlocStatus.fail(error: error.toString()),
        errorMessage: error.toString(),
      )),
      (page) => emit(state.copyWith(
        status: const BlocStatus.success(),
        jobs: page.items,
        currentPage: page.currentPage,
        hasReachedMax: page.currentPage >= page.lastPage,
      )),
    );
  }

  Future<void> _loadMore(Emitter<ImageHistoryState> emit) async {
    if (state.hasReachedMax || state.status.isLoadingMore()) return;

    emit(state.copyWith(status: const BlocStatus.loadingMore()));

    final nextPage = state.currentPage + 1;
    final result = await _listImageJobs(page: nextPage, perPage: 20);

    result.fold(
      (error) => emit(state.copyWith(
        status: BlocStatus.fail(error: error.toString()),
        errorMessage: error.toString(),
      )),
      (page) {
        final combined = List<ImageJob>.from(state.jobs)
          ..addAll(page.items);
        emit(state.copyWith(
          status: const BlocStatus.success(),
          jobs: combined,
          currentPage: page.currentPage,
          hasReachedMax: page.currentPage >= page.lastPage,
        ));
      },
    );
  }

  Future<void> _refresh(Emitter<ImageHistoryState> emit) async {
    emit(const ImageHistoryState());
    await _loadFirstPage(emit);
  }

  Future<void> _delete(String id, Emitter<ImageHistoryState> emit) async {
    final result = await _deleteImageJob(id);

    result.fold(
      (error) => _logger.warning('delete failed: $error'),
      (_) {
        final updated = state.jobs.where((job) => job.id != id).toList();
        emit(state.copyWith(jobs: updated));
      },
    );
  }
}
