import 'package:flutter/foundation.dart';
import '../data/models/project_model.dart';
import '../data/repositories/portfolio_repository.dart';

/// ViewModel managing project listing, category filtering, search, and detail lookups.
class ProjectsViewModel extends ChangeNotifier {
  ProjectsViewModel(this._repository)
      : _allProjects = _repository.getAllProjects();

  final PortfolioRepository _repository;
  final List<ProjectModel> _allProjects;

  ProjectCategory _selectedCategory = ProjectCategory.all;
  String _searchQuery = '';

  ProjectCategory get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  List<ProjectModel> get allProjects => _allProjects;

  List<ProjectModel> get filteredProjects {
    final query = _searchQuery.trim().toLowerCase();
    return _allProjects.where((project) {
      final matchesCategory = _selectedCategory == ProjectCategory.all ||
          project.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;

      return project.title.toLowerCase().contains(query) ||
          project.shortSubtitle.toLowerCase().contains(query) ||
          project.client.toLowerCase().contains(query) ||
          project.summary.toLowerCase().contains(query) ||
          project.fullTechStack.any((t) => t.toLowerCase().contains(query));
    }).toList(growable: false);
  }

  void selectCategory(ProjectCategory category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void clearFilters() {
    if (_selectedCategory == ProjectCategory.all && _searchQuery.isEmpty) {
      return;
    }
    _selectedCategory = ProjectCategory.all;
    _searchQuery = '';
    notifyListeners();
  }

  ProjectModel? getBySlug(String slug) => _repository.getProjectBySlug(slug);

  ProjectModel? getNextProject(String currentSlug) {
    final index = _allProjects.indexWhere((p) => p.slug == currentSlug);
    if (index == -1) return null;
    return _allProjects[(index + 1) % _allProjects.length];
  }
}
