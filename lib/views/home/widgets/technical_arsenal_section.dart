import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/models/skill_category_model.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/skill_chip.dart';

/// Grouped Technical Arsenal section (no messy logo wall).
class TechnicalArsenalSection extends StatelessWidget {
  const TechnicalArsenalSection({
    super.key,
    required this.categories,
  });

  final List<SkillCategoryModel> categories;

  @override
  Widget build(BuildContext context) {
    return MaxWidthContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: 'Technical Expertise',
            title: 'Technical Arsenal',
            subtitle:
                'Specialized in cross-platform Flutter engineering, offline-first GIS systems, clean modular architecture, and hardware-backed security.',
          ),
          const SizedBox(height: 28),
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final columns = width >= 1000
                  ? 3
                  : width >= 640
                      ? 2
                      : 1;
              const spacing = 18.0;
              final cardWidth = (width - spacing * (columns - 1)) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: categories.map((category) {
                  return SizedBox(
                    width: cardWidth,
                    child: _SkillCategoryCard(category: category),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillCategoryCard extends StatelessWidget {
  const _SkillCategoryCard({required this.category});
  final SkillCategoryModel category;

  String _moduleFileName(String title) {
    return '${title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}.dart';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Terminal-style module header
          Row(
            children: [
              Expanded(
                child: Text(
                  '> ${_moduleFileName(category.title)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 11,
                        letterSpacing: 0.3,
                        color: AppColors.secondary,
                      ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.emerald,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: AppColors.border, height: 1),
          const SizedBox(height: 14),
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.primaryLight.withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(
                  category.icon,
                  color: AppColors.primaryLight,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      category.subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textMuted,
                            fontSize: 12,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: category.skills
                .map((skill) => SkillChip(label: skill))
                .toList(),
          ),
        ],
      ),
    );
  }
}
