import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/section_header.dart';
import '../../viewmodels/home_viewmodel.dart';
import 'widgets/cta_banner_section.dart';
import 'widgets/engineering_workbench_section.dart';
import 'widgets/featured_projects_section.dart';
import 'widgets/hero_section.dart';
import 'widgets/technical_arsenal_section.dart';

/// Home landing page consuming [HomeViewModel] via Provider.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
    final sectionGap = Responsive.sectionSpacing(context);
    final currentRole = vm.experiences.first;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HeroSection(profile: vm.profile),
          SizedBox(height: Responsive.isMobile(context) ? 12 : 20),
          FeaturedProjectsSection(projects: vm.featuredProjects),
          SizedBox(height: sectionGap),
          const EngineeringWorkbenchSection(),
          SizedBox(height: sectionGap),
          TechnicalArsenalSection(categories: vm.skillCategories),
          SizedBox(height: sectionGap),
          // Compact Career Snapshot linking to full Experience timeline
          MaxWidthContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(
                  eyebrow: 'Career Snapshot',
                  title: 'Experience',
                  subtitle:
                      'Delivering enterprise and government-scale mobile systems in production.',
                  trailing: SecondaryOutlinedButton(
                    label: 'Full Timeline',
                    trailingIcon: Icons.arrow_forward,
                    compact: true,
                    onPressed: () => context.go(AppConstants.routeExperience),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: AppColors.cardGradient,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            currentRole.role,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.emerald.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppColors.emerald.withValues(alpha: 0.4),
                              ),
                            ),
                            child: const Text(
                              'Current Role',
                              style: TextStyle(
                                color: AppColors.emerald,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${currentRole.company}  ·  ${currentRole.period}  ·  ${currentRole.location}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.primaryLight,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        currentRole.summary,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: sectionGap),
          const CtaBannerSection(),
        ],
      ),
    );
  }
}
