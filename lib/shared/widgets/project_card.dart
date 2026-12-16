import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/url_helper.dart';
import '../../data/models/project_model.dart';
import 'phone_mockups.dart';
import 'skill_chip.dart';

/// Featured & Grid project card modeled directly after the reference mockup:
/// cropped phone preview on the left, title, subtitle, summary, tags,
/// "View Project ->" link, and Android/iOS store icons on the right.
class ProjectCard extends StatefulWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.onTap,
  });

  final ProjectModel project;
  final VoidCallback onTap;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
          decoration: BoxDecoration(
            gradient: AppColors.cardGradient,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _hovered
                  ? AppColors.primaryLight.withValues(alpha: 0.65)
                  : AppColors.border,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: _hovered
                    ? AppColors.primary.withValues(alpha: 0.18)
                    : Colors.black.withValues(alpha: 0.25),
                blurRadius: _hovered ? 26 : 16,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(17),
            child: Stack(
              children: [
                // Subtle cyber-cyan/violet top hairline glow on hover
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _hovered ? 1.0 : 0.25,
                    child: Container(
                      height: 2,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            AppColors.primaryLight,
                            AppColors.secondary,
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final narrow = constraints.maxWidth < 340;
                    if (narrow) {
                      return _buildVerticalCard(context, project);
                    }
                    return _buildHorizontalCard(context, project);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHorizontalCard(BuildContext context, ProjectModel project) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 18, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left cropped phone preview rising from the bottom
          SizedBox(
            width: 118,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: OverflowBox(
                alignment: Alignment.topCenter,
                maxHeight: 260,
                child: PhoneMockup(
                  type: project.mockupType,
                  width: 118,
                  height: 236,
                  cardVariant: true,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Right content column
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${project.indexLabel} // ${project.statusBadge.toUpperCase()}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 10,
                          letterSpacing: 0.8,
                          color: AppColors.secondary,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    project.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 18.5,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    project.shortSubtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Text(
                      project.summary,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 12.5,
                            height: 1.45,
                            color: AppColors.textPrimary.withValues(alpha: 0.78),
                          ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: project.cardTags
                        .map((tag) => SkillChip(label: tag, compact: true))
                        .toList(),
                  ),
                  const SizedBox(height: 12),
                  _CardFooter(project: project, onTap: widget.onTap),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalCard(BuildContext context, ProjectModel project) {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: SizedBox(
              height: 170,
              child: ClipRect(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: PhoneMockup(
                    type: project.mockupType,
                    width: 120,
                    height: 240,
                    cardVariant: true,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(project.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            project.shortSubtitle,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 10),
          Text(
            project.summary,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: project.cardTags
                .map((tag) => SkillChip(label: tag, compact: true))
                .toList(),
          ),
          const SizedBox(height: 16),
          _CardFooter(project: project, onTap: widget.onTap),
        ],
      ),
    );
  }
}

class _CardFooter extends StatelessWidget {
  const _CardFooter({required this.project, required this.onTap});

  final ProjectModel project;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(6),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View Project',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppColors.primaryLight,
                          fontSize: 13,
                        ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.arrow_forward,
                    size: 14,
                    color: AppColors.primaryLight,
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(
          width: 1,
          height: 14,
          color: AppColors.border,
          margin: const EdgeInsets.symmetric(horizontal: 8),
        ),
        if (project.supportsAndroid)
          Tooltip(
            message: project.androidStoreUrl != null
                ? 'Open on Google Play'
                : 'Android',
            child: InkWell(
              onTap: project.androidStoreUrl != null
                  ? () => UrlHelper.openUrl(context, project.androidStoreUrl!)
                  : null,
              borderRadius: BorderRadius.circular(6),
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(Icons.android, size: 17, color: AppColors.textPrimary),
              ),
            ),
          ),
        if (project.supportsIos)
          Tooltip(
            message:
                project.iosStoreUrl != null ? 'Open on App Store' : 'iOS',
            child: InkWell(
              onTap: project.iosStoreUrl != null
                  ? () => UrlHelper.openUrl(context, project.iosStoreUrl!)
                  : null,
              borderRadius: BorderRadius.circular(6),
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(Icons.apple, size: 17, color: AppColors.textPrimary),
              ),
            ),
          ),
      ],
    );
  }
}
