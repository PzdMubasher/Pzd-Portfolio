import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_helper.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/tech_background.dart';

class _NavItem {
  const _NavItem({
    required this.label,
    required this.route,
    required this.icon,
  });

  final String label;
  final String route;
  final IconData icon;
}

const List<_NavItem> _desktopNavItems = [
  _NavItem(label: 'Home', route: AppConstants.routeHome, icon: Icons.home_outlined),
  _NavItem(
      label: 'Projects',
      route: AppConstants.routeProjects,
      icon: Icons.apps_outlined),
  _NavItem(
      label: 'About',
      route: AppConstants.routeAbout,
      icon: Icons.person_outline),
  _NavItem(
      label: 'Experience',
      route: AppConstants.routeExperience,
      icon: Icons.work_outline),
  _NavItem(
      label: 'Contact',
      route: AppConstants.routeContact,
      icon: Icons.mail_outline),
];

/// Persistent responsive shell hosting the desktop top navbar, mobile drawer/bottom nav,
/// and the atmospheric dark navy/violet canvas.
class PortfolioShell extends StatelessWidget {
  const PortfolioShell({
    super.key,
    required this.location,
    required this.child,
  });

  final String location;
  final Widget child;

  bool _isRouteActive(String route) {
    if (route == AppConstants.routeHome) {
      return location == AppConstants.routeHome;
    }
    return location.startsWith(route);
  }

  int _mobileTabIndex() {
    if (location.startsWith(AppConstants.routeProjects)) return 1;
    if (location.startsWith(AppConstants.routeAbout) ||
        location.startsWith(AppConstants.routeExperience)) {
      return 2;
    }
    if (location.startsWith(AppConstants.routeContact)) return 3;
    return 0;
  }

  void _showCvDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.borderHighlight),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.description_outlined,
                  color: AppColors.primaryLight),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Curriculum Vitae',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Peerzada Mubasher — Software Engineer (Mobile)',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '4+ years building production Flutter, Android & iOS applications across government, GIS, healthcare, and hardware security domains (20K+ public downloads, 10K+ enterprise users).',
              style: TextStyle(color: AppColors.textSecondary, height: 1.5),
            ),
            SizedBox(height: 12),
            Text(
              'Request the latest PDF copy directly via email or view the full profile on LinkedIn.',
              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
          SecondaryOutlinedButton(
            label: 'LinkedIn',
            compact: true,
            onPressed: () {
              Navigator.of(dialogContext).pop();
              UrlHelper.openUrl(context, AppConstants.linkedInUrl);
            },
          ),
          PrimaryGradientButton(
            label: 'Request PDF',
            leadingIcon: Icons.mail_outline,
            onPressed: () {
              Navigator.of(dialogContext).pop();
              UrlHelper.sendEmail(
                context,
                email: AppConstants.email,
                subject: 'CV / Resume Request — Peerzada Mubasher',
                body:
                    'Hi Peerzada,\n\nCould you please share your latest CV PDF?\n',
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: isMobile ? _buildMobileDrawer(context) : null,
      bottomNavigationBar: isMobile ? _buildMobileBottomNav(context) : null,
      body: Stack(
        children: [
          // Engineering blueprint coordinate grid
          const Positioned.fill(child: TechGridBackground()),
          // Subtle ambient radial glows matching the design mockup
          Positioned(
            top: -140,
            right: -120,
            child: IgnorePointer(
              child: Container(
                width: 620,
                height: 620,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.20),
                      AppColors.primary.withValues(alpha: 0.04),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 260,
            left: -180,
            child: IgnorePointer(
              child: Container(
                width: 480,
                height: 480,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primaryDark.withValues(alpha: 0.14),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Main foreground column: Top Nav + Active Route Child
          Column(
            children: [
              _TopNavBar(
                isMobile: isMobile,
                isRouteActive: _isRouteActive,
                onDownloadCv: () => _showCvDialog(context),
              ),
              Expanded(child: child),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _BrandLogo(onTap: () {
                Navigator.of(context).pop();
                context.go(AppConstants.routeHome);
              }),
              const SizedBox(height: 28),
              ..._desktopNavItems.map((item) {
                final active = _isRouteActive(item.route);
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  tileColor: active
                      ? AppColors.primary.withValues(alpha: 0.16)
                      : Colors.transparent,
                  leading: Icon(
                    item.icon,
                    color: active
                        ? AppColors.primaryLight
                        : AppColors.textSecondary,
                  ),
                  title: Text(
                    item.label,
                    style: TextStyle(
                      color: active
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                      fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    context.go(item.route);
                  },
                );
              }),
              const Spacer(),
              SecondaryOutlinedButton(
                label: 'Download CV',
                leadingIcon: Icons.download_outlined,
                expand: true,
                onPressed: () {
                  Navigator.of(context).pop();
                  _showCvDialog(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileBottomNav(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: NavigationBar(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primary.withValues(alpha: 0.2),
        selectedIndex: _mobileTabIndex(),
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              context.go(AppConstants.routeHome);
            case 1:
              context.go(AppConstants.routeProjects);
            case 2:
              context.go(AppConstants.routeAbout);
            case 3:
              context.go(AppConstants.routeContact);
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppColors.primaryLight),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.apps_outlined),
            selectedIcon: Icon(Icons.apps, color: AppColors.primaryLight),
            label: 'Projects',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppColors.primaryLight),
            label: 'About',
          ),
          NavigationDestination(
            icon: Icon(Icons.mail_outline),
            selectedIcon: Icon(Icons.mail, color: AppColors.primaryLight),
            label: 'Contact',
          ),
        ],
      ),
    );
  }
}

class _TopNavBar extends StatelessWidget {
  const _TopNavBar({
    required this.isMobile,
    required this.isRouteActive,
    required this.onDownloadCv,
  });

  final bool isMobile;
  final bool Function(String route) isRouteActive;
  final VoidCallback onDownloadCv;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.85),
        border: const Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: MaxWidthContainer(
        child: Row(
          children: [
            _BrandLogo(onTap: () => context.go(AppConstants.routeHome)),
            if (!isMobile) ...[
              const SizedBox(width: 16),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (var i = 0; i < _desktopNavItems.length; i++)
                          _NavLink(
                            indexPrefix: '0${i + 1}.',
                            label: _desktopNavItems[i].label,
                            active: isRouteActive(_desktopNavItems[i].route),
                            onTap: () =>
                                context.go(_desktopNavItems[i].route),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              SecondaryOutlinedButton(
                label: 'Download CV',
                leadingIcon: Icons.download_outlined,
                compact: true,
                onPressed: onDownloadCv,
              ),
            ] else ...[
              const Spacer(),
              Builder(
                builder: (scaffoldContext) => IconButton(
                  tooltip: 'Menu',
                  icon: const Icon(Icons.menu, color: AppColors.textPrimary),
                  onPressed: () => Scaffold.of(scaffoldContext).openDrawer(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _BrandLogo extends StatelessWidget {
  const _BrandLogo({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                gradient: AppColors.primaryButtonGradient,
                borderRadius: BorderRadius.circular(9),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: const Icon(Icons.code, color: Colors.white, size: 19),
            ),
            const SizedBox(width: 12),
            Text(
              AppConstants.brandName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.9,
                    fontSize: 15,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.indexPrefix,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String indexPrefix;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = widget.active || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.indexPrefix,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 11,
                          letterSpacing: 0.4,
                          color: widget.active
                              ? AppColors.secondary
                              : AppColors.textMuted,
                        ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    widget.label,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontSize: 14,
                          fontWeight: widget.active
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: widget.active
                              ? AppColors.primaryLight
                              : (highlighted
                                  ? AppColors.textPrimary
                                  : AppColors.textSecondary),
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                height: 2,
                width: widget.active ? 26 : 0,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
