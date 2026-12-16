import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/models/profile_model.dart';
import '../../../shared/widgets/app_buttons.dart';
import '../../../shared/widgets/tech_background.dart';
import 'hero_phone_showcase.dart';

/// Hero section matching the visual design reference:
/// Eyebrow + bold headline with electric violet highlight + subheadline +
/// dual CTA row + 3 proof metrics + fanned 3-phone showcase on the right.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.profile});

  final ProfileModel profile;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Live telemetry pill + monospace role eyebrow
        Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.emerald.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.emerald.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const PulsingStatusDot(color: AppColors.emerald, size: 7),
                  const SizedBox(width: 8),
                  Text(
                    'SYS.ONLINE · ${profile.availabilityLabel.toUpperCase()}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 10.5,
                          color: AppColors.emerald,
                          letterSpacing: 0.8,
                        ),
                  ),
                ],
              ),
            ),
            Text(
              '// ${profile.eyebrow}',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    letterSpacing: 1.4,
                    fontSize: 11.5,
                    color: AppColors.primaryLight,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        // Headline with purple accent phrase
        RichText(
          text: TextSpan(
            style: isMobile
                ? Theme.of(context).textTheme.displayMedium
                : Theme.of(context).textTheme.displayLarge,
            children: [
              TextSpan(text: profile.heroHeadlinePrefix),
              TextSpan(
                text: profile.heroHeadlineAccent,
                style: const TextStyle(color: AppColors.primaryLight),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            profile.heroSubheadline,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: isMobile ? 15 : 16,
                ),
          ),
        ),
        const SizedBox(height: 20),
        const TechTerminalBar(),
        const SizedBox(height: 26),
        // Primary & Secondary CTAs
        Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            PrimaryGradientButton(
              label: 'Explore Projects',
              trailingIcon: Icons.arrow_forward,
              onPressed: () => context.go(AppConstants.routeProjects),
            ),
            SecondaryOutlinedButton(
              label: 'Get in Touch',
              leadingIcon: Icons.chat_bubble_outline,
              onPressed: () => context.go(AppConstants.routeContact),
            ),
          ],
        ),
        const SizedBox(height: 40),
        // Proof metrics bar
        _MetricsStrip(metrics: profile.metrics, isMobile: isMobile),
      ],
    );

    return MaxWidthContainer(
      padding: EdgeInsets.fromLTRB(
        Responsive.horizontalPadding(context),
        isMobile ? 28 : 44,
        Responsive.horizontalPadding(context),
        isMobile ? 36 : 56,
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 11, child: leftColumn),
                const SizedBox(width: 24),
                const Expanded(flex: 10, child: HeroPhoneShowcase()),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                leftColumn,
                const SizedBox(height: 36),
                const Center(child: HeroPhoneShowcase()),
              ],
            ),
    );
  }
}

class _MetricsStrip extends StatelessWidget {
  const _MetricsStrip({
    required this.metrics,
    required this.isMobile,
  });

  final List<StatMetricModel> metrics;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: isMobile ? 20 : 28,
      runSpacing: 16,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: metrics
          .map((metric) => _MetricItem(metric: metric))
          .toList(growable: false),
    );
  }
}

class _MetricItem extends StatelessWidget {
  const _MetricItem({required this.metric});
  final StatMetricModel metric;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          margin: const EdgeInsets.only(top: 2),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: AppColors.primaryLight.withValues(alpha: 0.25),
            ),
          ),
          child: Icon(metric.icon, size: 17, color: AppColors.primaryLight),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              metric.value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 25,
                    height: 1.05,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              metric.label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    height: 1.3,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
