/// Filter categories for the Projects showcase.
enum ProjectCategory {
  all('All Projects'),
  government('Government & Enterprise'),
  gis('GIS & Offline Systems'),
  security('Security & Integration'),
  healthcare('Healthcare');

  const ProjectCategory(this.label);
  final String label;
}

/// Identifies which bespoke Flutter phone mockup / preview visual to render.
enum ProjectMockupType {
  apDigiVerify,
  recap4ndc,
  iAmStillAlive,
  dscToken,
  gisSurvey,
}

/// Architecture flow step for technical case studies (e.g., RECAP4NDC, DSC Token).
class ArchitectureStep {
  const ArchitectureStep({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;
}

/// Optional rich technical deep-dive section for in-depth engineering case studies.
class CaseStudyDeepDiveSection {
  const CaseStudyDeepDiveSection({
    required this.title,
    this.badge,
    this.body,
    this.bullets = const [],
    this.diagramBlock,
    this.tags = const [],
  });

  final String title;
  final String? badge;
  final String? body;
  final List<String> bullets;
  final String? diagramBlock;
  final List<String> tags;
}

/// Domain model representing a portfolio project and its full case study.
class ProjectModel {
  const ProjectModel({
    required this.id,
    required this.slug,
    required this.indexLabel,
    required this.title,
    required this.shortSubtitle,
    required this.client,
    required this.statusBadge,
    required this.category,
    required this.summary,
    required this.overview,
    required this.problemStatement,
    required this.contributions,
    required this.technicalHighlights,
    required this.cardTags,
    required this.fullTechStack,
    required this.mockupType,
    required this.isFeatured,
    required this.supportsAndroid,
    required this.supportsIos,
    this.androidStoreUrl,
    this.iosStoreUrl,
    this.architectureFlow = const [],
    this.deepDiveSections = const [],
  });

  final String id;
  final String slug;
  final String indexLabel;
  final String title;
  final String shortSubtitle;
  final String client;
  final String statusBadge;
  final ProjectCategory category;
  final String summary;
  final String overview;
  final String problemStatement;
  final List<String> contributions;
  final List<String> technicalHighlights;
  final List<String> cardTags;
  final List<String> fullTechStack;
  final ProjectMockupType mockupType;
  final bool isFeatured;
  final bool supportsAndroid;
  final bool supportsIos;
  final String? androidStoreUrl;
  final String? iosStoreUrl;
  final List<ArchitectureStep> architectureFlow;
  final List<CaseStudyDeepDiveSection> deepDiveSections;

  bool get hasStoreLinks => androidStoreUrl != null || iosStoreUrl != null;
}
