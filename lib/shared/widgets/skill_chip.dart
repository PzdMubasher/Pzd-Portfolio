import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Sleek dark pill tag for technologies, domains, and status labels.
class SkillChip extends StatelessWidget {
  const SkillChip({
    super.key,
    required this.label,
    this.highlighted = false,
    this.compact = false,
  });

  final String label;
  final bool highlighted;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 12,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: highlighted
            ? AppColors.primary.withValues(alpha: 0.16)
            : AppColors.surfaceSubtle.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: highlighted
              ? AppColors.primaryLight.withValues(alpha: 0.45)
              : AppColors.border,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontSize: compact ? 10.5 : 11.5,
              letterSpacing: 0.2,
              fontWeight: FontWeight.w500,
              color: highlighted
                  ? AppColors.secondary
                  : AppColors.textPrimary.withValues(alpha: 0.88),
            ),
      ),
    );
  }
}
