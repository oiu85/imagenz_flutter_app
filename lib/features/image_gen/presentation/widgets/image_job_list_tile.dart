import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entities/image_job.dart';
import 'job_status_chip.dart';

class ImageJobListTile extends StatelessWidget {
  final ImageJob job;
  final String subtitle;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const ImageJobListTile({
    super.key,
    required this.job,
    required this.subtitle,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      child: ListTile(
        onTap: onTap,
        leading: _Thumbnail(url: job.thumbUrl ?? job.storedImageUrl),
        title: Text(
          job.prompt,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodyLarge,
        ),
        subtitle: Text(
          subtitle,
          style: theme.textTheme.bodySmall,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            JobStatusChip(status: job.status),
            SizedBox(height: 6.h),
            InkWell(
              onTap: onDelete,
              child: Icon(
                Icons.delete_outline,
                size: 18.sp,
                color: theme.colorScheme.error,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  final String? url;

  const _Thumbnail({this.url});

  @override
  Widget build(BuildContext context) {
    if (url == null || url!.isEmpty) {
      return Container(
        width: 54.w,
        height: 54.w,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: const Icon(Icons.image_outlined),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: CachedNetworkImage(
        imageUrl: url!,
        width: 54.w,
        height: 54.w,
        fit: BoxFit.cover,
        placeholder: (_, __) => Container(
          color: Theme.of(context).colorScheme.surfaceVariant,
        ),
        errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
      ),
    );
  }
}
