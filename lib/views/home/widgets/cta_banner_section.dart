import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/url_helper.dart';
import '../../../shared/widgets/app_buttons.dart';

/// Final Call-To-Action banner and minimal portfolio footer.
class CtaBannerSection extends StatelessWidget {
  const CtaBannerSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return MaxWidthContainer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(isMobile ? 24 : 40),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.22),
                  AppColors.surface,
                  AppColors.secondary.withValues(alpha: 0.10),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.borderHighlight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LET\'S COLLABORATE',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(height: 10),
                Text(
                  'Have a challenging mobile application idea?\nLet\'s build something meaningful.',
                  style: isMobile
                      ? Theme.of(context).textTheme.headlineMedium
                      : Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  'Available for senior Flutter engineering roles, mobile architecture consulting, and production Android & iOS delivery.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    PrimaryGradientButton(
                      label: 'Start a Conversation',
                      trailingIcon: Icons.arrow_forward,
                      onPressed: () => context.go(AppConstants.routeContact),
                    ),
                    SecondaryOutlinedButton(
                      label: AppConstants.email,
                      leadingIcon: Icons.mail_outline,
                      onPressed: () => UrlHelper.sendEmail(
                        context,
                        email: AppConstants.email,
                        subject: 'Mobile Engineering Opportunity',
                      ),
                    ),
                    SecondaryOutlinedButton(
                      label: 'Download CV',
                      leadingIcon: Icons.download_outlined,
                      onPressed: () =>
                          UrlHelper.openUrl(context, AppConstants.cvUrl),
                    ),
                    SecondaryOutlinedButton(
                      label: 'LinkedIn',
                      leadingIcon: Icons.open_in_new,
                      onPressed: () =>
                          UrlHelper.openUrl(context, AppConstants.linkedInUrl),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 44),
          const Divider(color: AppColors.border, height: 1),
          const SizedBox(height: 22),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 10,
            children: [
              Text(
                '© ${DateTime.now().year} ${AppConstants.fullName}. Engineered with Flutter, MVVM & Provider.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.textMuted),
              ),
            ],
          ),
          const SizedBox(height: 36),
        ],
      ),
    );
  }
}
