import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/project_model.dart';
import '../../shared/widgets/project_card.dart';
import '../../shared/widgets/section_header.dart';
import '../../viewmodels/projects_viewmodel.dart';
import '../home/widgets/cta_banner_section.dart';

/// Dedicated Projects catalog with category filtering and real-time search.
class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProjectsViewModel>();
    final projects = vm.filteredProjects;
    final isMobile = Responsive.isMobile(context);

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
                  eyebrow: 'Selected Work & Case Studies',
                  title: 'Projects',
                  subtitle:
                      'Five flagship engineering initiatives spanning government verification, offline-first GIS, healthcare, and hardware digital signing.',
                ),
                const SizedBox(height: 28),
                // Filter chips + search input
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ...ProjectCategory.values.map((category) {
                      final selected = vm.selectedCategory == category;
                      return ChoiceChip(
                        label: Text(category.label),
                        selected: selected,
                        onSelected: (_) => vm.selectCategory(category),
                        selectedColor: AppColors.primary,
                        backgroundColor: AppColors.surface,
                        labelStyle: TextStyle(
                          color: selected
                              ? Colors.white
                              : AppColors.textSecondary,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.w500,
                          fontSize: 13,
                        ),
                        side: BorderSide(
                          color:
                              selected ? AppColors.primaryLight : AppColors.border,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 18),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: TextField(
                    onChanged: vm.updateSearchQuery,
                    decoration: InputDecoration(
                      hintText: 'Search by project, client, or stack (e.g. GIS, PKCS#11)...',
                      prefixIcon: const Icon(Icons.search,
                          color: AppColors.textMuted, size: 20),
                      suffixIcon: vm.searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: vm.clearFilters,
                            )
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                if (projects.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(36),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.search_off,
                            size: 36, color: AppColors.textMuted),
                        const SizedBox(height: 12),
                        Text(
                          'No matching projects found.',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: vm.clearFilters,
                          child: const Text('Reset filters'),
                        ),
                      ],
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final width = constraints.maxWidth;
                      final columns = width >= 980 ? 2 : 1;
                      const spacing = 22.0;
                      final itemWidth =
                          (width - spacing * (columns - 1)) / columns;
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
                              onTap: () =>
                                  context.go('/projects/${project.slug}'),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const CtaBannerSection(),
        ],
      ),
    );
  }
}
