import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_helper.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/skill_chip.dart';
import '../../viewmodels/about_viewmodel.dart';
import '../home/widgets/cta_banner_section.dart';
import '../home/widgets/technical_arsenal_section.dart';

/// About page featuring split profile card, bio, engineering principles, and skills.
class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AboutViewModel>();
    final profile = vm.profile;
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    final profileCard = Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderHighlight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stylized monogram avatar ready to be swapped with a portrait photo
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              gradient: AppColors.primaryButtonGradient,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.35),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'PM',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(profile.name, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(
            profile.roleTitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.primaryLight,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 16, color: AppColors.textSecondary),
              const SizedBox(width: 6),
              Text(profile.location,
                  style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.emerald,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                profile.availabilityLabel,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.emerald,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: profile.coreDomains
                .map((domain) => SkillChip(label: domain, compact: true))
                .toList(),
          ),
          const SizedBox(height: 24),
          SecondaryOutlinedButton(
            label: 'Connect on LinkedIn',
            leadingIcon: Icons.open_in_new,
            expand: true,
            onPressed: () => UrlHelper.openUrl(context, profile.linkedInUrl),
          ),
        ],
      ),
    );

    final bioColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          profile.aboutHeadline,
          style: isMobile
              ? Theme.of(context).textTheme.headlineMedium
              : Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 16),
        Text(
          profile.aboutBio,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textPrimary.withValues(alpha: 0.88),
              ),
        ),
        const SizedBox(height: 28),
        Text(
          'ENGINEERING PHILOSOPHY',
          style: Theme.of(context).textTheme.labelSmall,
        ),
        const SizedBox(height: 14),
        ...profile.engineeringPhilosophy.map(
          (point) => Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle_outline,
                    size: 18, color: AppColors.primaryLight),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    point,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textPrimary.withValues(alpha: 0.88),
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            PrimaryGradientButton(
              label: 'View Experience Timeline',
              trailingIcon: Icons.arrow_forward,
              onPressed: () => context.go(AppConstants.routeExperience),
            ),
            SecondaryOutlinedButton(
              label: 'Explore Projects',
              onPressed: () => context.go(AppConstants.routeProjects),
            ),
          ],
        ),
      ],
    );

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
                  eyebrow: 'About Me',
                  title: 'Who I Am',
                  subtitle:
                      'Mobile software engineer crafting resilient Flutter & native applications used by thousands.',
                ),
                const SizedBox(height: 32),
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 5, child: profileCard),
                      const SizedBox(width: 28),
                      Expanded(flex: 8, child: bioColumn),
                    ],
                  )
                else
                  Column(
                    children: [
                      profileCard,
                      const SizedBox(height: 28),
                      bioColumn,
                    ],
                  ),
              ],
            ),
          ),
          SizedBox(height: Responsive.sectionSpacing(context) * 0.6),
          TechnicalArsenalSection(categories: vm.skillCategories),
          SizedBox(height: Responsive.sectionSpacing(context)),
          const CtaBannerSection(),
        ],
      ),
    );
  }
}
