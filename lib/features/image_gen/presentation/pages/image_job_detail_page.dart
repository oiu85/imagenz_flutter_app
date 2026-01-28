import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_view/photo_view.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/di/app_dependencies.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/status/ui_helper.dart';
import '../../domain/entities/image_job.dart';
import '../../domain/usecases/save_image_use_case.dart';
import '../bloc/image_job_detail_bloc.dart';
import '../bloc/image_job_detail_event.dart';
import '../bloc/image_job_detail_state.dart';
import '../widgets/job_status_chip.dart';

class ImageJobDetailPage extends StatelessWidget {
  final String jobId;

  const ImageJobDetailPage({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ImageJobDetailBloc>()
        ..add(ImageJobDetailEvent.loadRequested(jobId)),
      child: _ImageJobDetailView(jobId: jobId),
    );
  }
}

class _ImageJobDetailView extends StatelessWidget {
  final String jobId;

  const _ImageJobDetailView({required this.jobId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Job Detail')),
      body: BlocBuilder<ImageJobDetailBloc, ImageJobDetailState>(
        builder: (context, state) {
          final job = state.job;
          if (job == null && state.status.isSuccess()) {
            return const Center(child: Text('Job not found.'));
          }

          return Column(
            children: [
              UiHelperStatus(
                state: state.status,
                message: state.errorMessage,
                onRetry: state.status.isFail()
                    ? () => context.read<ImageJobDetailBloc>().add(
                          const ImageJobDetailEvent.refreshRequested(),
                        )
                    : null,
              ),
              if (job != null)
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(16.w),
                    children: [
                      _ImagePreview(job: job),
                      SizedBox(height: 16.h),
                      Row(
                        children: [
                          Text(
                            'Status',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const Spacer(),
                          JobStatusChip(status: job.status),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        job.prompt,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      SizedBox(height: 12.h),
                      _DetailRow(label: 'Size', value: job.size),
                      _DetailRow(label: 'Quality', value: job.quality),
                      _DetailRow(
                        label: 'Created',
                        value: _formatTimestamp(context, job.createdAt),
                      ),
                      if (job.completedAt != null)
                        _DetailRow(
                          label: 'Completed',
                          value: _formatTimestamp(context, job.completedAt),
                        ),
                      SizedBox(height: 20.h),
                      _ActionBar(job: job),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  String _formatTimestamp(BuildContext context, DateTime? value) {
    return context.read<ImageJobDetailBloc>().formatTimestamp(value);
  }
}

class _ImagePreview extends StatelessWidget {
  final ImageJob job;

  const _ImagePreview({required this.job});

  @override
  Widget build(BuildContext context) {
    final url = job.storedImageUrl;
    if (url == null || url.isEmpty) {
      return Container(
        height: 220.h,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: const Center(child: Icon(Icons.image_outlined, size: 48)),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: SizedBox(
        height: 320.h,
        child: PhotoView(
          imageProvider: CachedNetworkImageProvider(url),
          backgroundDecoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
          ),
        ),
      ),
    );
  }
}

class _ActionBar extends StatelessWidget {
  final ImageJob job;

  const _ActionBar({required this.job});

  @override
  Widget build(BuildContext context) {
    final saveUseCase = getIt<SaveImageUseCase>();

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: job.storedImageUrl == null
                    ? null
                    : () => Share.share(job.storedImageUrl!),
                icon: const Icon(Icons.share_outlined),
                label: const Text('Share'),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: job.storedImageUrl == null
                    ? null
                    : () => _saveImage(context, saveUseCase, job),
                icon: const Icon(Icons.download_outlined),
                label: const Text('Save'),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => context
                    .read<ImageJobDetailBloc>()
                    .add(ImageJobDetailEvent.deleteRequested(job.id)),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Delete'),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: ElevatedButton(
                onPressed: () => context.push(
                  AppRoutes.imageGen,
                  extra: {
                    'prompt': job.prompt,
                    'size': job.size,
                    'quality': job.quality,
                  },
                ),
                child: const Text('Regenerate'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _saveImage(
    BuildContext context,
    SaveImageUseCase saveImageUseCase,
    ImageJob job,
  ) async {
    final status = Platform.isIOS
        ? await Permission.photos.request()
        : await Permission.storage.request();
    if (!status.isGranted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Storage permission denied.')),
      );
      return;
    }

    final url = job.storedImageUrl;
    if (url == null || url.isEmpty) return;

    final result = await saveImageUseCase(
      url: url,
      fileName: 'image_${job.id}.png',
    );

    result.fold(
      (error) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Save failed: $error')),
      ),
      (path) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Saved to $path')),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: Row(
        children: [
          Text(label, style: theme.textTheme.bodyMedium),
          const Spacer(),
          Text(value, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
