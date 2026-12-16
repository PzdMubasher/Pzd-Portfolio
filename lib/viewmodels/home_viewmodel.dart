import 'package:flutter/foundation.dart';
import '../data/models/experience_model.dart';
import '../data/models/profile_model.dart';
import '../data/models/project_model.dart';
import '../data/models/skill_category_model.dart';
import '../data/repositories/portfolio_repository.dart';

/// ViewModel for the Home landing page.
class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._repository) {
    _loadData();
  }

  final PortfolioRepository _repository;

  late final ProfileModel _profile;
  late final List<ProjectModel> _featuredProjects;
  late final List<SkillCategoryModel> _skillCategories;
  late final List<ExperienceModel> _experiences;

  ProfileModel get profile => _profile;
  List<ProjectModel> get featuredProjects => _featuredProjects;
  List<SkillCategoryModel> get skillCategories => _skillCategories;
  List<ExperienceModel> get experiences => _experiences;

  void _loadData() {
    _profile = _repository.getProfile();
    _featuredProjects = _repository.getFeaturedProjects();
    _skillCategories = _repository.getSkillCategories();
    _experiences = _repository.getExperiences();
  }
}
