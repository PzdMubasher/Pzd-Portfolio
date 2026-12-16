import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_helper.dart';
import '../../data/models/project_model.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/phone_mockups.dart';
import '../../shared/widgets/skill_chip.dart';
import '../../viewmodels/projects_viewmodel.dart';
import '../home/widgets/cta_banner_section.dart';

/// Detailed case study template for each of the 5 portfolio projects.
class ProjectDetailView extends StatelessWidget {
  const ProjectDetailView({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProjectsViewModel>();
    final project = vm.getBySlug(slug);

    if (project == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Project not found',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 16),
              PrimaryGradientButton(
                label: 'Back to Projects',
                leadingIcon: Icons.arrow_back,
                onPressed: () => context.go(AppConstants.routeProjects),
              ),
            ],
          ),
        ),
      );
    }

    final nextProject = vm.getNextProject(project.slug);
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MaxWidthContainer(
            padding: EdgeInsets.fromLTRB(
              Responsive.horizontalPadding(context),
              isMobile ? 24 : 40,
              Responsive.horizontalPadding(context),
              48,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back breadcrumb
                TextButton.icon(
                  onPressed: () => context.go(AppConstants.routeProjects),
                  icon: const Icon(Icons.arrow_back, size: 18),
                  label: const Text('All Projects'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.textSecondary,
                    padding: EdgeInsets.zero,
                  ),
                ),
                const SizedBox(height: 20),

                // Hero Case-Study Header Card
                Container(
                  padding: EdgeInsets.all(isMobile ? 22 : 36),
                  decoration: BoxDecoration(
                    gradient: AppColors.cardGradient,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.borderHighlight),
                  ),
                  child: isDesktop
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                                flex: 12,
                                child: _CaseStudyHeaderCopy(project: project)),
                            const SizedBox(width: 32),
                            Expanded(
                              flex: 7,
                              child: Center(
                                child: PhoneMockup(
                                  type: project.mockupType,
                                  width: 210,
                                  height: 410,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _CaseStudyHeaderCopy(project: project),
                            const SizedBox(height: 28),
                            Center(
                              child: PhoneMockup(
                                type: project.mockupType,
                                width: 195,
                                height: 380,
                              ),
                            ),
                          ],
                        ),
                ),

                const SizedBox(height: 36),

                // 01 Overview & Problem Statement
                _CaseStudySection(
                  number: '01',
                  title: 'Project Overview & Challenge',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project.overview,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.textPrimary.withValues(alpha: 0.9),
                            ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceElevated,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'PROBLEM SOLVED',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              project.problemStatement,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // 02 Contributions & 03 Technical Highlights
                LayoutBuilder(
                  builder: (context, constraints) {
                    final sideBySide = constraints.maxWidth >= 820;
                    final contrib = _CaseStudySection(
                      number: '02',
                      title: 'My Contribution',
                      child: _BulletList(items: project.contributions),
                    );
                    final highlights = _CaseStudySection(
                      number: '03',
                      title: 'Technical Highlights',
                      child: _BulletList(
                        items: project.technicalHighlights,
                        accentColor: AppColors.secondary,
                      ),
                    );

                    if (sideBySide) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: contrib),
                          const SizedBox(width: 20),
                          Expanded(child: highlights),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        contrib,
                        const SizedBox(height: 20),
                        highlights,
                      ],
                    );
                  },
                ),

                // 04 System Architecture Flow
                if (project.architectureFlow.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  _CaseStudySection(
                    number: '04',
                    title: 'Architecture & Data Flow',
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final wide = constraints.maxWidth >= 780;
                        if (wide) {
                          return Row(
                            children: [
                              for (var i = 0;
                                  i < project.architectureFlow.length;
                                  i++) ...[
                                Expanded(
                                  child: _ArchitectureNode(
                                    stepNumber: i + 1,
                                    step: project.architectureFlow[i],
                                  ),
                                ),
                                if (i < project.architectureFlow.length - 1)
                                  const Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 6),
                                    child: Icon(Icons.arrow_forward,
                                        size: 16,
                                        color: AppColors.primaryLight),
                                  ),
                              ],
                            ],
                          );
                        }
                        return Column(
                          children: [
                            for (var i = 0;
                                i < project.architectureFlow.length;
                                i++) ...[
                              _ArchitectureNode(
                                stepNumber: i + 1,
                                step: project.architectureFlow[i],
                              ),
                              if (i < project.architectureFlow.length - 1)
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 6),
                                  child: Icon(Icons.arrow_downward,
                                      size: 16, color: AppColors.primaryLight),
                                ),
                            ],
                          ],
                        );
                      },
                    ),
                  ),
                ],

                // Optional Deep-Dive Technical Sections (e.g. DSC Token Case Study)
                if (project.deepDiveSections.isNotEmpty) ...[
                  for (var i = 0; i < project.deepDiveSections.length; i++) ...[
                    const SizedBox(height: 24),
                    _DeepDiveSectionCard(
                      number: (i + 5).toString().padLeft(2, '0'),
                      section: project.deepDiveSections[i],
                    ),
                  ],
                ],

                // Next Project Navigation
                if (nextProject != null) ...[
                  const SizedBox(height: 36),
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 16,
                      runSpacing: 14,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'NEXT CASE STUDY',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${nextProject.title} — ${nextProject.shortSubtitle}',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ],
                        ),
                        PrimaryGradientButton(
                          label: 'Read Case Study',
                          trailingIcon: Icons.arrow_forward,
                          onPressed: () =>
                              context.go('/projects/${nextProject.slug}'),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const CtaBannerSection(),
        ],
      ),
    );
  }
}

class _CaseStudyHeaderCopy extends StatelessWidget {
  const _CaseStudyHeaderCopy({required this.project});
  final ProjectModel project;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            SkillChip(
              label: 'PROJECT ${project.indexLabel}',
              highlighted: true,
            ),
            SkillChip(label: project.statusBadge),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          project.title,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 8),
        Text(
          '${project.client}  ·  ${project.shortSubtitle}',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.primaryLight,
              ),
        ),
        const SizedBox(height: 16),
        Text(
          project.summary,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: project.fullTechStack
              .map((tech) => SkillChip(label: tech))
              .toList(),
        ),
        if (project.hasStoreLinks) ...[
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              if (project.androidStoreUrl != null)
                PrimaryGradientButton(
                  label: 'Google Play Store',
                  leadingIcon: Icons.android,
                  trailingIcon: Icons.open_in_new,
                  onPressed: () =>
                      UrlHelper.openUrl(context, project.androidStoreUrl!),
                ),
              if (project.iosStoreUrl != null)
                SecondaryOutlinedButton(
                  label: 'Apple App Store',
                  leadingIcon: Icons.apple,
                  trailingIcon: Icons.open_in_new,
                  onPressed: () =>
                      UrlHelper.openUrl(context, project.iosStoreUrl!),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _CaseStudySection extends StatelessWidget {
  const _CaseStudySection({
    required this.number,
    required this.title,
    required this.child,
  });

  final String number;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                number,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 13,
                      color: AppColors.primaryLight,
                    ),
              ),
              const SizedBox(width: 10),
              Container(width: 24, height: 1, color: AppColors.borderHighlight),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  const _BulletList({
    required this.items,
    this.accentColor = AppColors.primaryLight,
  });

  final List<String> items;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: accentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textPrimary.withValues(alpha: 0.88),
                          ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _ArchitectureNode extends StatelessWidget {
  const _ArchitectureNode({
    required this.stepNumber,
    required this.step,
  });

  final int stepNumber;
  final ArchitectureStep step;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'STEP 0$stepNumber',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 10.5,
                  color: AppColors.secondary,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            step.title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15),
          ),
          const SizedBox(height: 4),
          Text(
            step.subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
          ),
        ],
      ),
    );
  }
}

class _DeepDiveSectionCard extends StatelessWidget {
  const _DeepDiveSectionCard({
    required this.number,
    required this.section,
  });

  final String number;
  final CaseStudyDeepDiveSection section;

  @override
  Widget build(BuildContext context) {
    return _CaseStudySection(
      number: number,
      title: section.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (section.badge != null) ...[
            SkillChip(
              label: section.badge!,
              highlighted: true,
              compact: true,
            ),
            const SizedBox(height: 14),
          ],
          if (section.body != null) ...[
            Text(
              section.body!,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textPrimary.withValues(alpha: 0.88),
                  ),
            ),
            const SizedBox(height: 16),
          ],
          if (section.diagramBlock != null) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.backgroundDeep,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderHighlight),
              ),
              child: Text(
                section.diagramBlock!,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 12,
                      height: 1.55,
                      letterSpacing: 0.2,
                      color: AppColors.secondary,
                    ),
              ),
            ),
            const SizedBox(height: 16),
          ],
          if (section.bullets.isNotEmpty)
            _BulletList(
              items: section.bullets,
              accentColor: AppColors.secondary,
            ),
          if (section.tags.isNotEmpty) ...[
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: section.tags
                  .map((tag) => SkillChip(label: tag))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
