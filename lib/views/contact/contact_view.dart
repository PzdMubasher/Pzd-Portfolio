import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_helper.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/section_header.dart';
import '../../viewmodels/contact_viewmodel.dart';

/// Contact page with direct channels, one-click email copy, LinkedIn, and CV download.
class ContactView extends StatelessWidget {
  const ContactView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ContactViewModel>();
    final profile = vm.profile;
    final isMobile = Responsive.isMobile(context);

    final tiles = [
      _ContactInfoTile(
        icon: Icons.mail_outline,
        label: 'Email',
        value: profile.email,
        actionLabel: 'Copy',
        onTap: () => UrlHelper.sendEmail(context, email: profile.email),
        onSecondaryAction: () => UrlHelper.copyToClipboard(
          context,
          profile.email,
          label: 'Email address',
        ),
      ),
      _ContactInfoTile(
        icon: Icons.open_in_new,
        label: 'LinkedIn',
        value: 'linkedin.com/in/peerzada-mubasher',
        actionLabel: 'Open',
        onTap: () => UrlHelper.openUrl(context, profile.linkedInUrl),
      ),
      _ContactInfoTile(
        icon: Icons.description_outlined,
        label: 'Curriculum Vitae',
        value: 'Peerzada_Mubasher_CV.pdf (Google Drive)',
        actionLabel: 'Download',
        onTap: () => UrlHelper.openUrl(context, AppConstants.cvUrl),
      ),
      _ContactInfoTile(
        icon: Icons.location_on_outlined,
        label: 'Location',
        value: '${profile.location} · Open to Remote & Relocation',
      ),
    ];

    return SingleChildScrollView(
      child: MaxWidthContainer(
        padding: EdgeInsets.fromLTRB(
          Responsive.horizontalPadding(context),
          isMobile ? 28 : 48,
          Responsive.horizontalPadding(context),
          64,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              eyebrow: 'Get in Touch',
              title: 'Contact',
              subtitle:
                  'Reach out directly via email, connect on LinkedIn, or download my CV.',
            ),
            const SizedBox(height: 32),
            // Highlighted direct-contact banner
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(isMobile ? 22 : 34),
              decoration: BoxDecoration(
                gradient: AppColors.cardGradient,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.borderHighlight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Have a challenging mobile application idea?',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Let\'s build something meaningful.',
                    style: (isMobile
                            ? Theme.of(context).textTheme.headlineMedium
                            : Theme.of(context).textTheme.headlineLarge)
                        ?.copyWith(color: AppColors.primaryLight),
                  ),
                  const SizedBox(height: 22),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      PrimaryGradientButton(
                        label: 'Email ${profile.email}',
                        leadingIcon: Icons.mail_outline,
                        onPressed: () => UrlHelper.sendEmail(
                          context,
                          email: profile.email,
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
                            UrlHelper.openUrl(context, profile.linkedInUrl),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Responsive 2-column grid of direct channels
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 740 ? 2 : 1;
                const spacing = 16.0;
                final tileWidth =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: tiles
                      .map((tile) => SizedBox(width: tileWidth, child: tile))
                      .toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactInfoTile extends StatelessWidget {
  const _ContactInfoTile({
    required this.icon,
    required this.label,
    required this.value,
    this.actionLabel,
    this.onTap,
    this.onSecondaryAction,
  });

  final IconData icon;
  final String label;
  final String value;
  final String? actionLabel;
  final VoidCallback? onTap;
  final VoidCallback? onSecondaryAction;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, color: AppColors.primaryLight, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 14.5,
                        ),
                  ),
                ],
              ),
            ),
            if (actionLabel != null &&
                (onSecondaryAction != null || onTap != null))
              TextButton(
                onPressed: onSecondaryAction ?? onTap,
                child: Text(actionLabel!),
              ),
          ],
        ),
      ),
    );
  }
}
