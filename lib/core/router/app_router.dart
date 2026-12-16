import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../views/about/about_view.dart';
import '../../views/contact/contact_view.dart';
import '../../views/experience/experience_view.dart';
import '../../views/home/home_view.dart';
import '../../views/projects/project_detail_view.dart';
import '../../views/projects/projects_view.dart';
import '../../views/shell/portfolio_shell.dart';
import '../constants/app_constants.dart';

/// Declarative GoRouter configuration with a persistent [PortfolioShell].
class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> _shellNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'shell');

  static GoRouter createRouter() {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: AppConstants.routeHome,
      routes: [
        ShellRoute(
          navigatorKey: _shellNavigatorKey,
          builder: (context, state, child) {
            return PortfolioShell(
              location: state.uri.path,
              child: child,
            );
          },
          routes: [
            GoRoute(
              path: AppConstants.routeHome,
              name: 'home',
              pageBuilder: (context, state) => _fadePage(
                state: state,
                child: const HomeView(),
              ),
            ),
            GoRoute(
              path: AppConstants.routeProjects,
              name: 'projects',
              pageBuilder: (context, state) => _fadePage(
                state: state,
                child: const ProjectsView(),
              ),
              routes: [
                GoRoute(
                  path: ':slug',
                  name: 'project-detail',
                  pageBuilder: (context, state) {
                    final slug = state.pathParameters['slug'] ?? '';
                    return _fadePage(
                      state: state,
                      child: ProjectDetailView(slug: slug),
                    );
                  },
                ),
              ],
            ),
            GoRoute(
              path: AppConstants.routeAbout,
              name: 'about',
              pageBuilder: (context, state) => _fadePage(
                state: state,
                child: const AboutView(),
              ),
            ),
            GoRoute(
              path: AppConstants.routeExperience,
              name: 'experience',
              pageBuilder: (context, state) => _fadePage(
                state: state,
                child: const ExperienceView(),
              ),
            ),
            GoRoute(
              path: AppConstants.routeContact,
              name: 'contact',
              pageBuilder: (context, state) => _fadePage(
                state: state,
                child: const ContactView(),
              ),
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => PortfolioShell(
        location: state.uri.path,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '404 — Page Not Found',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.go(AppConstants.routeHome),
                child: const Text('Return Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static CustomTransitionPage<void> _fadePage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 220),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}
