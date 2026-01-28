import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/app_dependencies.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/status/ui_helper.dart';
import '../../../../core/utils/clock.dart';
import '../../domain/entities/image_job.dart';
import '../bloc/image_history_bloc.dart';
import '../bloc/image_history_event.dart';
import '../bloc/image_history_state.dart';
import '../widgets/image_job_list_tile.dart';

class ImageHistoryPage extends StatelessWidget {
  const ImageHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ImageHistoryBloc>()
        ..add(const ImageHistoryEvent.loadRequested()),
      child: const _ImageHistoryView(),
    );
  }
}

class _ImageHistoryView extends StatelessWidget {
  const _ImageHistoryView();

  @override
  Widget build(BuildContext context) {
    final clock = getIt<IClock>();

    return Scaffold(
      appBar: AppBar(title: const Text('Generation History')),
      body: BlocBuilder<ImageHistoryBloc, ImageHistoryState>(
        builder: (context, state) {
          if (state.jobs.isEmpty && state.status.isSuccess()) {
            return const Center(child: Text('No history yet.'));
          }

          return Column(
            children: [
              UiHelperStatus(
                state: state.status,
                message: state.errorMessage,
                onRetry: state.status.isFail()
                    ? () => context.read<ImageHistoryBloc>().add(
                          const ImageHistoryEvent.loadRequested(),
                        )
                    : null,
              ),
              Expanded(
                child: NotificationListener<ScrollNotification>(
                  onNotification: (notification) {
                    if (notification.metrics.pixels >=
                        notification.metrics.maxScrollExtent * 0.9) {
                      context.read<ImageHistoryBloc>().add(
                            const ImageHistoryEvent.loadMoreRequested(),
                          );
                    }
                    return false;
                  },
                  child: ListView.builder(
                    itemCount: state.jobs.length,
                    itemBuilder: (context, index) {
                      final job = state.jobs[index];
                      final subtitle = _formatTime(job, clock);
                      return ImageJobListTile(
                        job: job,
                        subtitle: subtitle,
                        onTap: () => context.push(
                          AppRoutes.imageGenDetail(job.id),
                        ),
                        onDelete: () => context.read<ImageHistoryBloc>().add(
                              ImageHistoryEvent.deleteRequested(job.id),
                            ),
                      );
                    },
                  ),
                ),
              ),
              if (state.status.isLoadingMore())
                Padding(
                  padding: EdgeInsets.all(12.w),
                  child: const CircularProgressIndicator(),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.imageGen),
        child: const Icon(Icons.add),
      ),
    );
  }

  String _formatTime(ImageJob job, IClock clock) {
    final createdAt = job.createdAt;
    if (createdAt == null) return '';
    final now = clock.now();
    final diff = now.difference(createdAt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
