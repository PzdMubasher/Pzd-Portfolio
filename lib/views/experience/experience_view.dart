import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/skill_chip.dart';
import '../../viewmodels/experience_viewmodel.dart';
import '../home/widgets/cta_banner_section.dart';

/// Vertical career and education timeline view.
class ExperienceView extends StatelessWidget {
  const ExperienceView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ExperienceViewModel>();
    final isMobile = Responsive.isMobile(context);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MaxWidthContainer(
            padding: EdgeInsets.fromLTRB(
              Responsive.horizontalPadding(context),
              isMobile ? 28 : 48,
              Responsive.horizontalPadding(context),
              48,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  eyebrow: 'Career & Education',
                  title: 'Experience',
                  subtitle:
                      '4+ years shipping production Flutter, Android, and iOS applications across enterprise and government ecosystems.',
                ),
                const SizedBox(height: 36),

                // Work Experience Timeline
                ...vm.experiences.map(
                  (exp) => _TimelineEntry(
                    isActive: exp.isCurrent,
                    period: exp.period,
                    location: exp.location,
                    title: exp.role,
                    organization: exp.company,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          exp.summary,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'KEY RESPONSIBILITIES',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        const SizedBox(height: 12),
                        ...exp.responsibilities.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(top: 6),
                                  child: Icon(Icons.circle,
                                      size: 6, color: AppColors.primaryLight),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    item,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColors.textPrimary
                                              .withValues(alpha: 0.88),
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: exp.highlights
                              .map((h) => SkillChip(label: h, highlighted: true))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Education Timeline
                ...vm.education.map(
                  (edu) => _TimelineEntry(
                    isActive: false,
                    period: edu.period,
                    location: edu.location,
                    title: edu.degree,
                    organization: edu.institution,
                    isLast: true,
                    child: Text(
                      'Built a strong foundation in software engineering, data structures, databases, and mobile application development.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const CtaBannerSection(),
        ],
      ),
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({
    required this.isActive,
    required this.period,
    required this.location,
    required this.title,
    required this.organization,
    required this.child,
    this.isLast = false,
  });

  final bool isActive;
  final String period;
  final String location;
  final String title;
  final String organization;
  final Widget child;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline rail
          SizedBox(
            width: 28,
            child: Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  margin: const EdgeInsets.only(top: 6),
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.primary : AppColors.surfaceElevated,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isActive
                          ? AppColors.primaryLight
                          : AppColors.borderHighlight,
                      width: 2.5,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      color: AppColors.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Content card
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: AppColors.cardGradient,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isActive
                      ? AppColors.borderHighlight
                      : AppColors.border,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SkillChip(label: period, highlighted: isActive, compact: true),
                      Text(
                        location,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textMuted,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(title, style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 4),
                  Text(
                    organization,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.primaryLight,
                        ),
                  ),
                  const SizedBox(height: 14),
                  child,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
