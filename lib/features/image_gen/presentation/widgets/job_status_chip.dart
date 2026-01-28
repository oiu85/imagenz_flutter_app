import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entities/image_job.dart';

class JobStatusChip extends StatelessWidget {
  final ImageJobStatus status;

  const JobStatusChip({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final label = _label(status);
    final color = _color(theme, status);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _label(ImageJobStatus status) {
    switch (status) {
      case ImageJobStatus.processing:
        return 'Processing';
      case ImageJobStatus.retrying:
        return 'Retrying';
      case ImageJobStatus.success:
        return 'Success';
      case ImageJobStatus.failed:
        return 'Failed';
      case ImageJobStatus.blocked:
        return 'Blocked';
      case ImageJobStatus.limited:
        return 'Limited';
      case ImageJobStatus.queued:
      default:
        return 'Queued';
    }
  }

  Color _color(ThemeData theme, ImageJobStatus status) {
    switch (status) {
      case ImageJobStatus.success:
        return Colors.green;
      case ImageJobStatus.failed:
      case ImageJobStatus.blocked:
        return theme.colorScheme.error;
      case ImageJobStatus.limited:
        return Colors.orange;
      case ImageJobStatus.processing:
      case ImageJobStatus.retrying:
        return theme.colorScheme.primary;
      case ImageJobStatus.queued:
      default:
        return theme.colorScheme.secondary;
    }
  }
}
