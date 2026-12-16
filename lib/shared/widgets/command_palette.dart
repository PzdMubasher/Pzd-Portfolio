import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/url_helper.dart';
import '../../viewmodels/projects_viewmodel.dart';

class _CommandItem {
  const _CommandItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.onExecute,
    this.shortcut,
  });

  final String title;
  final String subtitle;
  final String category;
  final IconData icon;
  final VoidCallback onExecute;
  final String? shortcut;
}

/// Raycast / VS Code-inspired Command Palette (Ctrl+K / Cmd+K) for instant
/// navigation across routes, case studies, CV download, and contact actions.
class CommandPaletteDialog extends StatefulWidget {
  const CommandPaletteDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.68),
      builder: (_) => const CommandPaletteDialog(),
    );
  }

  @override
  State<CommandPaletteDialog> createState() => _CommandPaletteDialogState();
}

class _CommandPaletteDialogState extends State<CommandPaletteDialog> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_CommandItem> _buildCommands(BuildContext context) {
    final projects = context.read<ProjectsViewModel>().allProjects;
    return [
      _CommandItem(
        title: 'Download CV (Google Drive)',
        subtitle: 'Open Peerzada Mubasher\'s latest resume PDF',
        category: 'QUICK ACTION',
        icon: Icons.download_outlined,
        shortcut: 'PDF',
        onExecute: () {
          Navigator.of(context).pop();
          UrlHelper.openUrl(context, AppConstants.cvUrl);
        },
      ),
      _CommandItem(
        title: 'Copy Email Address',
        subtitle: AppConstants.email,
        category: 'QUICK ACTION',
        icon: Icons.copy_outlined,
        shortcut: 'MAIL',
        onExecute: () {
          Navigator.of(context).pop();
          UrlHelper.copyToClipboard(
            context,
            AppConstants.email,
            label: 'Email address',
          );
        },
      ),
      _CommandItem(
        title: 'Open LinkedIn Profile',
        subtitle: 'linkedin.com/in/peerzada-mubasher',
        category: 'QUICK ACTION',
        icon: Icons.open_in_new,
        onExecute: () {
          Navigator.of(context).pop();
          UrlHelper.openUrl(context, AppConstants.linkedInUrl);
        },
      ),
      _CommandItem(
        title: 'Go to Home',
        subtitle: 'Overview, interactive lab & featured mobile apps',
        category: 'NAVIGATION',
        icon: Icons.home_outlined,
        shortcut: '01',
        onExecute: () {
          Navigator.of(context).pop();
          context.go(AppConstants.routeHome);
        },
      ),
      _CommandItem(
        title: 'Go to Projects',
        subtitle: 'Filter all 5 production apps & technical case studies',
        category: 'NAVIGATION',
        icon: Icons.apps_outlined,
        shortcut: '02',
        onExecute: () {
          Navigator.of(context).pop();
          context.go(AppConstants.routeProjects);
        },
      ),
      _CommandItem(
        title: 'Go to About',
        subtitle: 'Engineering philosophy, profile & technical arsenal',
        category: 'NAVIGATION',
        icon: Icons.person_outline,
        shortcut: '03',
        onExecute: () {
          Navigator.of(context).pop();
          context.go(AppConstants.routeAbout);
        },
      ),
      _CommandItem(
        title: 'Go to Experience',
        subtitle: 'GISFY Private Limited career & education timeline',
        category: 'NAVIGATION',
        icon: Icons.work_outline,
        shortcut: '04',
        onExecute: () {
          Navigator.of(context).pop();
          context.go(AppConstants.routeExperience);
        },
      ),
      _CommandItem(
        title: 'Go to Contact',
        subtitle: 'Direct channels & project inquiry form',
        category: 'NAVIGATION',
        icon: Icons.mail_outline,
        shortcut: '05',
        onExecute: () {
          Navigator.of(context).pop();
          context.go(AppConstants.routeContact);
        },
      ),
      ...projects.map(
        (p) => _CommandItem(
          title: p.title,
          subtitle: '${p.client} · ${p.shortSubtitle}',
          category: 'CASE STUDY',
          icon: Icons.smartphone_outlined,
          shortcut: p.indexLabel,
          onExecute: () {
            Navigator.of(context).pop();
            context.go('/projects/${p.slug}');
          },
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final allCommands = _buildCommands(context);
    final q = _query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? allCommands
        : allCommands
            .where(
              (c) =>
                  c.title.toLowerCase().contains(q) ||
                  c.subtitle.toLowerCase().contains(q) ||
                  c.category.toLowerCase().contains(q),
            )
            .toList(growable: false);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 520),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.borderHighlight, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.25),
                blurRadius: 38,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Search input bar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 12, 12),
                child: Row(
                  children: [
                    const Icon(Icons.terminal,
                        color: AppColors.secondary, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        autofocus: true,
                        onChanged: (value) => setState(() => _query = value),
                        onSubmitted: (_) {
                          if (filtered.isNotEmpty) {
                            filtered.first.onExecute();
                          }
                        },
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.textPrimary,
                            ),
                        decoration: const InputDecoration(
                          hintText:
                              'Type a command, project, or action (e.g. CV, GIS, PKCS#11)...',
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          filled: false,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceElevated,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(
                        'ESC',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                              color: AppColors.textMuted,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: AppColors.border, height: 1),
              // Command list
              Flexible(
                child: filtered.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(28),
                        child: Text(
                          'No matching commands for "$_query".',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const Divider(
                          color: AppColors.border,
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                        ),
                        itemBuilder: (context, index) {
                          final item = filtered[index];
                          return ListTile(
                            onTap: item.onExecute,
                            dense: true,
                            leading: Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: Icon(item.icon,
                                  size: 17, color: AppColors.primaryLight),
                            ),
                            title: Text(
                              item.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontSize: 14),
                            ),
                            subtitle: Text(
                              item.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.textSecondary),
                            ),
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceElevated,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Text(
                                item.shortcut ?? item.category,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      fontSize: 10,
                                      color: AppColors.secondary,
                                    ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
