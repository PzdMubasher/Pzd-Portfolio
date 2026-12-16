/// Represents a work experience entry in the career timeline.
class ExperienceModel {
  const ExperienceModel({
    required this.company,
    required this.role,
    required this.period,
    required this.location,
    required this.summary,
    required this.responsibilities,
    required this.highlights,
    this.isCurrent = false,
  });

  final String company;
  final String role;
  final String period;
  final String location;
  final String summary;
  final List<String> responsibilities;
  final List<String> highlights;
  final bool isCurrent;
}

/// Represents an education entry.
class EducationModel {
  const EducationModel({
    required this.degree,
    required this.institution,
    required this.period,
    required this.location,
  });

  final String degree;
  final String institution;
  final String period;
  final String location;
}
