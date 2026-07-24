import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/status_badge.dart';
import '../models/timeline_step.dart';

/// The vertical progress timeline on the Application Status screen
/// (Request Submitted -> Under Review -> Decision Pending).
class RequestTimeline extends StatelessWidget {
  const RequestTimeline({super.key, required this.steps});

  final List<TimelineStep> steps;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < steps.length; i++)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    _StepIcon(status: steps[i].status),
                    if (i != steps.length - 1)
                      Expanded(
                        child: Container(
                          width: 2,
                          color: steps[i].status == TimelineStepStatus.completed
                              ? AppColors.success
                              : AppColors.divider,
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      bottom: i != steps.length - 1 ? AppSpacing.lg : 0,
                    ),
                    child: _StepContent(step: steps[i]),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _StepIcon extends StatelessWidget {
  const _StepIcon({required this.status});

  final TimelineStepStatus status;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case TimelineStepStatus.completed:
        return Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.success,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_rounded, color: Colors.white, size: 16),
        );
      case TimelineStepStatus.current:
        return Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          ),
        );
      case TimelineStepStatus.upcoming:
        return Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border, width: 2),
          ),
        );
    }
  }
}

class _StepContent extends StatelessWidget {
  const _StepContent({required this.step});

  final TimelineStep step;

  StatusBadgeVariant get _badgeVariant {
    switch (step.status) {
      case TimelineStepStatus.completed:
        return StatusBadgeVariant.success;
      case TimelineStepStatus.current:
        return StatusBadgeVariant.info;
      case TimelineStepStatus.upcoming:
        return StatusBadgeVariant.neutral;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isUpcoming = step.status == TimelineStepStatus.upcoming;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            Text(
              step.title,
              style: AppTextStyles.titleMedium.copyWith(
                color: isUpcoming ? AppColors.textMuted : AppColors.textPrimary,
              ),
            ),
            StatusBadge(label: step.badgeLabel, variant: _badgeVariant),
          ],
        ),
        if (step.subtitle != null) ...[
          const SizedBox(height: 4),
          Text(step.subtitle!, style: AppTextStyles.bodySmall),
        ],
      ],
    );
  }
}
