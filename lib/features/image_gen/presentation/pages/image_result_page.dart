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

class ImageResultPage extends StatelessWidget {
  final String jobId;

  const ImageResultPage({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ImageJobDetailBloc>()
        ..add(ImageJobDetailEvent.loadRequested(jobId)),
      child: _ImageResultView(jobId: jobId),
    );
  }
}

class _ImageResultView extends StatelessWidget {
  final String jobId;

  const _ImageResultView({required this.jobId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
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
                  child: Column(
                    children: [
                      Expanded(child: _ImagePreview(job: job)),
                      Padding(
                        padding: EdgeInsets.all(16.w),
                        child: _ActionBar(job: job),
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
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
        margin: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: const Center(child: Icon(Icons.image_outlined, size: 48)),
      );
    }

    return Padding(
      padding: EdgeInsets.all(16.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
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
        SizedBox(
          width: double.infinity,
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
