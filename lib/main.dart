import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_constants.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/portfolio_repository.dart';
import 'viewmodels/about_viewmodel.dart';
import 'viewmodels/contact_viewmodel.dart';
import 'viewmodels/experience_viewmodel.dart';
import 'viewmodels/home_viewmodel.dart';
import 'viewmodels/projects_viewmodel.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key, this.repository});

  final PortfolioRepository? repository;

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  late final PortfolioRepository _repository;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? const LocalPortfolioRepository();
    _router = AppRouter.createRouter();
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<PortfolioRepository>.value(value: _repository),
        ChangeNotifierProvider<HomeViewModel>(
          create: (_) => HomeViewModel(_repository),
        ),
        ChangeNotifierProvider<ProjectsViewModel>(
          create: (_) => ProjectsViewModel(_repository),
        ),
        ChangeNotifierProvider<AboutViewModel>(
          create: (_) => AboutViewModel(_repository),
        ),
        ChangeNotifierProvider<ExperienceViewModel>(
          create: (_) => ExperienceViewModel(_repository),
        ),
        ChangeNotifierProvider<ContactViewModel>(
          create: (_) => ContactViewModel(_repository),
        ),
      ],
      child: MaterialApp.router(
        title: '${AppConstants.fullName} — Mobile Software Engineer',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: _router,
      ),
    );
  }
}
