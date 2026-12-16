import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_helper.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/section_header.dart';
import '../../viewmodels/contact_viewmodel.dart';

/// Contact page with direct links, one-click email copy, and validated inquiry form.
class ContactView extends StatefulWidget {
  const ContactView({super.key});

  @override
  State<ContactView> createState() => _ContactViewState();
}

class _ContactViewState extends State<ContactView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit(ContactViewModel vm) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await vm.markSubmitted();
    if (!mounted) return;
    await UrlHelper.sendEmail(
      context,
      email: vm.profile.email,
      subject: vm.buildMailtoSubject(),
      body: vm.buildMailtoBody(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ContactViewModel>();
    final profile = vm.profile;
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    final directChannels = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Have a challenging mobile application idea?',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 6),
        Text(
          'Let\'s build something meaningful.',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: AppColors.primaryLight,
              ),
        ),
        const SizedBox(height: 24),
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
        const SizedBox(height: 14),
        _ContactInfoTile(
          icon: Icons.open_in_new,
          label: 'LinkedIn',
          value: 'linkedin.com/in/peerzada-mubasher',
          actionLabel: 'Open',
          onTap: () => UrlHelper.openUrl(context, profile.linkedInUrl),
        ),
        const SizedBox(height: 14),
        _ContactInfoTile(
          icon: Icons.description_outlined,
          label: 'Curriculum Vitae',
          value: 'Peerzada_Mubasher_CV.pdf (Google Drive)',
          actionLabel: 'Download',
          onTap: () => UrlHelper.openUrl(context, AppConstants.cvUrl),
        ),
        const SizedBox(height: 14),
        _ContactInfoTile(
          icon: Icons.location_on_outlined,
          label: 'Location',
          value: '${profile.location} · Open to Remote & Relocation',
        ),
      ],
    );

    final contactForm = Container(
      padding: EdgeInsets.all(isMobile ? 20 : 28),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Send a Message',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(
              'Share your project scope, role details, or architecture challenge.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 22),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Your Name',
                hintText: 'Jane Doe',
              ),
              validator: vm.validateName,
              onChanged: vm.updateName,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                hintText: 'jane@company.com',
              ),
              validator: vm.validateEmail,
              onChanged: vm.updateEmail,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _subjectController,
              decoration: const InputDecoration(
                labelText: 'Subject (Optional)',
                hintText: 'Senior Flutter Role / Mobile App Project',
              ),
              onChanged: vm.updateSubject,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _messageController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Message',
                hintText: 'Tell me about what you are building...',
                alignLabelWithHint: true,
              ),
              validator: vm.validateMessage,
              onChanged: vm.updateMessage,
            ),
            const SizedBox(height: 20),
            if (vm.submittedSuccessfully)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.emerald.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.emerald.withValues(alpha: 0.45),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check_circle, color: AppColors.emerald, size: 18),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Your email client has been opened with your message ready to send.',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            PrimaryGradientButton(
              label: vm.isSubmitting ? 'Preparing Email...' : 'Send Message',
              trailingIcon: Icons.send_outlined,
              expand: true,
              onPressed: vm.isSubmitting ? null : () => _handleSubmit(vm),
            ),
          ],
        ),
      ),
    );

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
                  'Reach out directly via email, LinkedIn, or the inquiry form below.',
            ),
            const SizedBox(height: 36),
            if (isDesktop)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 5, child: directChannels),
                  const SizedBox(width: 36),
                  Expanded(flex: 6, child: contactForm),
                ],
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  directChannels,
                  const SizedBox(height: 32),
                  contactForm,
                ],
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
            if (actionLabel != null && (onSecondaryAction != null || onTap != null))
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
