import 'package:flutter/foundation.dart';
import '../data/models/experience_model.dart';
import '../data/models/profile_model.dart';
import '../data/models/skill_category_model.dart';
import '../data/repositories/portfolio_repository.dart';

/// ViewModel for the About & Technical Expertise screen.
class AboutViewModel extends ChangeNotifier {
  AboutViewModel(PortfolioRepository repository)
      : profile = repository.getProfile(),
        skillCategories = repository.getSkillCategories(),
        education = repository.getEducation();

  final ProfileModel profile;
  final List<SkillCategoryModel> skillCategories;
  final List<EducationModel> education;
}
