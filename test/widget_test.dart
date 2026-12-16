import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pzd_portfolio/data/models/project_model.dart';
import 'package:pzd_portfolio/data/repositories/portfolio_repository.dart';
import 'package:pzd_portfolio/main.dart';
import 'package:pzd_portfolio/viewmodels/contact_viewmodel.dart';
import 'package:pzd_portfolio/viewmodels/projects_viewmodel.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });
  group('MVVM ViewModels', () {
    const repository = LocalPortfolioRepository();

    test('ProjectsViewModel filters by category and search query', () {
      final vm = ProjectsViewModel(repository);
      expect(vm.allProjects.length, 5);
      expect(vm.filteredProjects.length, 5);

      vm.selectCategory(ProjectCategory.gis);
      expect(vm.filteredProjects.length, 2);

      vm.selectCategory(ProjectCategory.all);
      vm.updateSearchQuery('PKCS#11');
      expect(vm.filteredProjects.length, 1);
      expect(vm.filteredProjects.first.slug, 'dsc-token');

      vm.clearFilters();
      expect(vm.filteredProjects.length, 5);
    });

    test('ContactViewModel validates form fields correctly', () {
      final vm = ContactViewModel(repository);
      expect(vm.validateName(''), isNotNull);
      expect(vm.validateName('Peerzada'), isNull);
      expect(vm.validateEmail('invalid-email'), isNotNull);
      expect(vm.validateEmail('pzdmubi@gmail.com'), isNull);
      expect(vm.validateMessage('short'), isNotNull);
      expect(vm.validateMessage('Looking to discuss a Flutter role.'), isNull);
    });
  });

  testWidgets('PortfolioApp renders Home screen and navigates to Projects', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('PEERZADA MUBASHER'), findsOneWidget);
    expect(find.text('Featured Projects'), findsOneWidget);
    expect(find.text('AP DigiVerify'), findsAtLeastNWidgets(1));

    await tester.tap(find.text('Explore Projects'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('DSC Token SDK'), findsAtLeastNWidgets(1));
    expect(find.text('GIS Survey Applications'), findsAtLeastNWidgets(1));
  });
}
