import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/app_dependencies.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/status/ui_helper.dart';
import '../../domain/entities/image_job.dart';
import '../bloc/image_generate_bloc.dart';
import '../bloc/image_generate_event.dart';
import '../bloc/image_generate_state.dart';
import '../widgets/job_status_chip.dart';

class ImageGeneratePage extends StatelessWidget {
  final String? initialPrompt;
  final String? initialSize;
  final String? initialQuality;

  const ImageGeneratePage({
    super.key,
    this.initialPrompt,
    this.initialSize,
    this.initialQuality,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ImageGenerateBloc>(),
      child: _ImageGenerateView(
        initialPrompt: initialPrompt,
        initialSize: initialSize,
        initialQuality: initialQuality,
      ),
    );
  }
}

class _ImageGenerateView extends StatefulWidget {
  final String? initialPrompt;
  final String? initialSize;
  final String? initialQuality;

  const _ImageGenerateView({
    this.initialPrompt,
    this.initialSize,
    this.initialQuality,
  });

  @override
  State<_ImageGenerateView> createState() => _ImageGenerateViewState();
}

class _ImageGenerateViewState extends State<_ImageGenerateView> {
  late final TextEditingController _promptController;
  final List<String> _sizes = const [
    '1024x1024',
    '1024x1536',
    '1536x1024',
  ];
  String _selectedSize = '1024x1024';
  String _quality = 'hd';

  @override
  void initState() {
    super.initState();
    _promptController = TextEditingController(
      text: widget.initialPrompt ?? '',
    );
    if (widget.initialSize != null &&
        _sizes.contains(widget.initialSize)) {
      _selectedSize = widget.initialSize!;
    }
    if (widget.initialQuality != null) {
      _quality = widget.initialQuality!;
    }
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Image Generation'),
        actions: [
          IconButton(
            onPressed: () => context.push(AppRoutes.imageGenHistory),
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: BlocBuilder<ImageGenerateBloc, ImageGenerateState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UiHelperStatus(
                  state: state.status,
                  message: state.errorMessage,
                  onRetry: state.status.isFail()
                      ? () => _submit(context)
                      : null,
                ),
                Text(
                  'Prompt',
                  style: theme.textTheme.titleMedium,
                ),
                SizedBox(height: 8.h),
                TextField(
                  controller: _promptController,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: 'Describe the image you want to create...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Size',
                  style: theme.textTheme.titleMedium,
                ),
                SizedBox(height: 8.h),
                DropdownButtonFormField<String>(
                  value: _selectedSize,
                  items: _sizes
                      .map((size) => DropdownMenuItem(
                            value: size,
                            child: Text(size),
                          ))
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => _selectedSize = value);
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Quality',
                  style: theme.textTheme.titleMedium,
                ),
                SizedBox(height: 8.h),
                DropdownButtonFormField<String>(
                  value: _quality,
                  items: const [
                    DropdownMenuItem(value: 'hd', child: Text('HD')),
                  ],
                  onChanged: (_) {},
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  width: double.infinity,
                  height: 48.h,
                  child: ElevatedButton(
                    onPressed: state.status.isLoading()
                        ? null
                        : () => _submit(context),
                    child: const Text('Generate'),
                  ),
                ),
                SizedBox(height: 24.h),
                if (state.job != null) _JobStatusCard(job: state.job!),
              ],
            ),
          );
        },
      ),
    );
  }

  void _submit(BuildContext context) {
    context.read<ImageGenerateBloc>().add(
          ImageGenerateEvent.submitted(
            prompt: _promptController.text.trim(),
            size: _selectedSize,
            quality: _quality,
          ),
        );
  }
}

class _JobStatusCard extends StatelessWidget {
  final ImageJob job;

  const _JobStatusCard({required this.job});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isReady = job.status == ImageJobStatus.success &&
        (job.storedImageUrl?.isNotEmpty ?? false);

    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Current Job',
                  style: theme.textTheme.titleMedium,
                ),
                const Spacer(),
                JobStatusChip(status: job.status),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              job.prompt,
              style: theme.textTheme.bodyMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 12.h),
            if (job.status == ImageJobStatus.processing ||
                job.status == ImageJobStatus.retrying ||
                job.status == ImageJobStatus.queued)
              Row(
                children: [
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Generating...',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            if (job.errorMessage != null && job.errorMessage!.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: Text(
                  job.errorMessage!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ),
            if (isReady)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => context.push(
                    AppRoutes.imageGenResult(job.id),
                  ),
                  child: const Text('View Result'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
