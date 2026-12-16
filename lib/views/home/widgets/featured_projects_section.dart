import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/models/project_model.dart';
import '../../../shared/widgets/app_buttons.dart';
import '../../../shared/widgets/project_card.dart';
import '../../../shared/widgets/section_header.dart';

/// Featured Projects 3-column showcase matching the bottom half of the reference image.
class FeaturedProjectsSection extends StatelessWidget {
  const FeaturedProjectsSection({
    super.key,
    required this.projects,
  });

  final List<ProjectModel> projects;

  @override
  Widget build(BuildContext context) {
    return MaxWidthContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Featured Projects',
            subtitle:
                'Production-grade mobile applications solving real-world problems across government, environment, healthcare and enterprise domains.',
            trailing: SecondaryOutlinedButton(
              label: 'View All Projects',
              trailingIcon: Icons.arrow_forward,
              compact: true,
              onPressed: () => context.go(AppConstants.routeProjects),
            ),
          ),
          const SizedBox(height: 28),
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final crossAxisCount = width >= 1040
                  ? 3
                  : width >= 680
                      ? 2
                      : 1;
              const spacing = 20.0;
              final itemWidth =
                  (width - spacing * (crossAxisCount - 1)) / crossAxisCount;
              final itemHeight = width < 380 ? 448.0 : 306.0;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: projects.map((project) {
                  return SizedBox(
                    width: itemWidth,
                    height: itemHeight,
                    child: ProjectCard(
                      project: project,
                      onTap: () => context.go('/projects/${project.slug}'),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
