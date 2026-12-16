import 'package:flutter/foundation.dart';
import '../data/models/experience_model.dart';
import '../data/models/profile_model.dart';
import '../data/repositories/portfolio_repository.dart';

/// ViewModel for the Experience & Education career timeline.
class ExperienceViewModel extends ChangeNotifier {
  ExperienceViewModel(PortfolioRepository repository)
      : profile = repository.getProfile(),
        experiences = repository.getExperiences(),
        education = repository.getEducation();

  final ProfileModel profile;
  final List<ExperienceModel> experiences;
  final List<EducationModel> education;
}
