import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../models/experience_model.dart';
import '../models/profile_model.dart';
import '../models/project_model.dart';
import '../models/skill_category_model.dart';

/// Contract for sourcing portfolio data (easily swappable with a CMS/API later).
abstract class PortfolioRepository {
  ProfileModel getProfile();
  List<ProjectModel> getAllProjects();
  List<ProjectModel> getFeaturedProjects();
  ProjectModel? getProjectBySlug(String slug);
  List<SkillCategoryModel> getSkillCategories();
  List<ExperienceModel> getExperiences();
  List<EducationModel> getEducation();
}

/// Structured local implementation seeded with Peerzada Mubasher's CV & blueprint.
class LocalPortfolioRepository implements PortfolioRepository {
  const LocalPortfolioRepository();

  @override
  ProfileModel getProfile() {
    return const ProfileModel(
      name: AppConstants.fullName,
      brandLabel: AppConstants.brandName,
      eyebrow: 'SOFTWARE ENGINEER — MOBILE',
      roleTitle: 'Senior Flutter & Mobile Application Engineer | Cross-Platform App Architect',
      heroHeadlinePrefix: 'Building reliable mobile experiences for ',
      heroHeadlineAccent: 'real-world challenges.',
      heroSubheadline:
          'Flutter & cross-platform engineer focused on offline-first architecture, secure integrations and production-ready Android and iOS applications.',
      aboutHeadline:
          'Engineering reliable mobile solutions for complex real-world challenges.',
      aboutBio:
          'I am a Mobile Software Engineer specializing in Flutter and native Android development. My work spans government technology, GIS-based applications, healthcare platforms and secure digital integrations. I enjoy solving challenging engineering problems and building scalable applications that perform reliably in real-world environments.',
      engineeringPhilosophy: [
        'Offline-first resilience: field and enterprise apps should work seamlessly even with zero connectivity.',
        'Clean, modular architecture: maintainable MVVM & Clean Architecture layers built for long-term scale.',
        'Security by design: hardware-backed signing, RBAC, and proactive security audit remediation.',
        'End-to-end ownership: from architectural blueprint and UI craft to Play Store & App Store delivery.',
      ],
      email: AppConstants.email,
      linkedInUrl: AppConstants.linkedInUrl,
      location: 'Hyderabad, India',
      availabilityLabel: 'Available for opportunities',
      metrics: [
        StatMetricModel(
          value: '4+',
          label: 'Years Experience',
          icon: Icons.calendar_today_outlined,
        ),
        StatMetricModel(
          value: '20K+',
          label: 'Public App Downloads',
          icon: Icons.download_outlined,
        ),
        StatMetricModel(
          value: '10K+',
          label: 'Additional Enterprise\nUsers',
          icon: Icons.groups_outlined,
        ),
      ],
      coreDomains: [
        'Government Technology',
        'Offline-First GIS & Forestry',
        'Healthcare Platforms',
        'Hardware Security & PKCS#11',
      ],
    );
  }

  @override
  List<ProjectModel> getAllProjects() {
    return const [
      ProjectModel(
        id: 'ap-digiverify',
        slug: 'ap-digiverify',
        indexLabel: '01',
        title: 'AP DigiVerify',
        shortSubtitle: 'QR certificate verification',
        client: 'Government of Andhra Pradesh',
        statusBadge: 'Live · Android & iOS',
        category: ProjectCategory.government,
        summary:
            'A cross-platform QR certificate authentication and verification system with secure, blockchain-backed validation.',
        overview:
            'AP DigiVerify is an official cross-platform mobile application built for the Government of Andhra Pradesh (RTGS) to authenticate and verify official citizen certificates via QR codes, secure APIs, and blockchain-backed validation.',
        problemStatement:
            'Manual verification of government-issued certificates is slow and vulnerable to tampering. Citizens and departments needed an instant, tamper-proof mobile workflow to validate authenticity anywhere.',
        contributions: [
          'End-to-end Flutter cross-platform application architecture and UI implementation.',
          'High-speed QR code scanning and verification ID fallback workflows.',
          'Secure REST API integration with blockchain-backed certificate validation.',
          'Production deployment and release management across Google Play Store and Apple App Store.',
        ],
        technicalHighlights: [
          'Instant camera-based QR scanning with real-time cryptographic payload verification.',
          'Hardened API communication and security-audit compliant error handling.',
          'Responsive, accessible verification history and offline verification state handling.',
          'Deployed at state-government scale for both Android and iOS devices.',
        ],
        cardTags: ['Flutter', 'Dart', 'Blockchain'],
        fullTechStack: [
          'Flutter',
          'Dart',
          'REST API',
          'QR Verification',
          'Blockchain Validation',
          'Android & iOS',
        ],
        mockupType: ProjectMockupType.apDigiVerify,
        isFeatured: true,
        supportsAndroid: true,
        supportsIos: true,
        androidStoreUrl:
            'https://play.google.com/store/apps/details?id=com.rtgs.ap_digi_verify',
        iosStoreUrl:
            'https://apps.apple.com/in/app/ap-digiverify/id6752564540',
        architectureFlow: [
          ArchitectureStep(
            title: 'QR / ID Capture',
            subtitle: 'Camera scanner or manual Verification ID entry',
          ),
          ArchitectureStep(
            title: 'Secure API Gateway',
            subtitle: 'Authenticated payload validation with RTGS backend',
          ),
          ArchitectureStep(
            title: 'Blockchain Verification',
            subtitle: 'Tamper-proof ledger hash match for certificate integrity',
          ),
          ArchitectureStep(
            title: 'Verified Result',
            subtitle: 'Structured certificate rendering & local audit history',
          ),
        ],
      ),
      ProjectModel(
        id: 'recap4ndc',
        slug: 'recap4ndc',
        indexLabel: '02',
        title: 'RECAP4NDC (FMPS)',
        shortSubtitle: 'Offline-first GIS forest monitoring',
        client: 'Gujarat Forest Department & GIZ',
        statusBadge: 'Live · Android & iOS',
        category: ProjectCategory.gis,
        summary:
            'A GIS-based forest monitoring and patrolling application with offline map caching, NDVI change monitoring and field data collection.',
        overview:
            'Built for the Gujarat Forest Department in partnership with GIZ, RECAP4NDC (Forest Monitoring & Patrolling System) empowers field officers to patrol remote forest divisions, inspect NDVI vegetation changes, and record geotagged surveys completely offline.',
        problemStatement:
            'Forest patrol teams operate deep in remote territories without cellular connectivity. Standard online mapping tools fail in the field, preventing timely incident reporting and NDVI boundary monitoring.',
        contributions: [
          'GeoServer WMS/WFS map-layer caching for reliable offline map rendering.',
          'NDVI change monitoring visualization and polygon area inspection.',
          'Background-resilient GPS route tracking and patrol logging.',
          'Offline geolocation capture, local SQLite storage, and conflict-safe field sync.',
          'Firebase Cloud Messaging (FCM) integration for real-time department alerts.',
        ],
        technicalHighlights: [
          'Offline-first architecture with local tile/layer caching and queued synchronization.',
          'Precision GPS polyline recording and geofenced forest beat boundaries.',
          'NDVI vegetation change overlays to highlight deforestation or canopy shifts.',
          'Delivered across both Android and iOS for enterprise field adoption.',
        ],
        cardTags: ['Flutter', 'GIS', 'Offline-First'],
        fullTechStack: [
          'Flutter',
          'GeoServer',
          'WMS / WFS',
          'NDVI Monitoring',
          'SQLite',
          'GPS Tracking',
          'Firebase (FCM)',
        ],
        mockupType: ProjectMockupType.recap4ndc,
        isFeatured: true,
        supportsAndroid: true,
        supportsIos: true,
        androidStoreUrl:
            'https://play.google.com/store/apps/details?id=com.gujfd.recap4ndc',
        iosStoreUrl: 'https://apps.apple.com/us/app/fmps/id6799890322',
        architectureFlow: [
          ArchitectureStep(
            title: 'Pre-Field Sync',
            subtitle: 'Cache GeoServer WMS/WFS layers & NDVI tiles locally',
          ),
          ArchitectureStep(
            title: 'Offline Field Patrol',
            subtitle: 'GPS route tracking, geotagged photos & survey forms in SQLite',
          ),
          ArchitectureStep(
            title: 'Connectivity Detection',
            subtitle: 'Automatic network state monitoring & sync queue validation',
          ),
          ArchitectureStep(
            title: 'Cloud & FCM Sync',
            subtitle: 'Transactional upload to backend & department push alerts',
          ),
        ],
      ),
      ProjectModel(
        id: 'iam-still-alive',
        slug: 'iam-still-alive',
        indexLabel: '03',
        title: 'I Am Still Alive',
        shortSubtitle: 'Patient and provider communication',
        client: 'US-based Oncology Platform',
        statusBadge: 'Live · Android & iOS',
        category: ProjectCategory.healthcare,
        summary:
            'A cross-platform healthcare application enabling real-time communication between patients and healthcare providers with secure, role-based access.',
        overview:
            'I Am Still Alive is a cross-platform oncology healthcare application connecting patients with their care teams through real-time messaging, appointment visibility, and structured care plans under strict role-based security.',
        problemStatement:
            'Oncology patients and care providers require dependable, privacy-conscious real-time communication and care-plan coordination without the friction or exposure of generic consumer messaging apps.',
        contributions: [
          'Implemented secure authentication and session management flows.',
          'Engineered Role-Based Access Control (RBAC) tailoring experiences for patients and providers.',
          'Built real-time patient-provider messaging workflows with delivery/read states.',
          'Delivered unified cross-platform Flutter UI for both Android and iOS.',
        ],
        technicalHighlights: [
          'Strict RBAC route and feature guards separating patient and clinician capabilities.',
          'Low-latency real-time chat architecture with resilient reconnection handling.',
          'Compassionate, accessible UI designed for daily patient check-ins and care plans.',
          'Published on Google Play Store and Apple App Store.',
        ],
        cardTags: ['Flutter', 'RBAC', 'Real-time Chat'],
        fullTechStack: [
          'Flutter',
          'Dart',
          'RBAC',
          'Real-time Messaging',
          'Secure Auth',
          'REST API',
          'Android & iOS',
        ],
        mockupType: ProjectMockupType.iAmStillAlive,
        isFeatured: true,
        supportsAndroid: true,
        supportsIos: true,
        androidStoreUrl:
            'https://play.google.com/store/apps/details?id=org.iamstillalive.app',
        iosStoreUrl:
            'https://apps.apple.com/in/app/i-am-still-alive/id6752023048',
        architectureFlow: [
          ArchitectureStep(
            title: 'Secure Auth & RBAC',
            subtitle: 'Token-backed login with patient/provider role claims',
          ),
          ArchitectureStep(
            title: 'Care Dashboard',
            subtitle: 'Role-scoped appointments, care plan & messaging entry',
          ),
          ArchitectureStep(
            title: 'Real-Time Messaging',
            subtitle: 'Bidirectional encrypted provider-patient chat channel',
          ),
          ArchitectureStep(
            title: 'Audit & Notifications',
            subtitle: 'Reliable alert delivery for critical care updates',
          ),
        ],
      ),
      ProjectModel(
        id: 'dsc-token',
        slug: 'dsc-token',
        indexLabel: '04',
        title: 'DSC Token SDK',
        shortSubtitle: 'Hardware-backed digital signing',
        client: 'Enterprise & Government Digital Signing',
        statusBadge: 'Technical Case Study',
        category: ProjectCategory.security,
        summary:
            'A specialized Android and iOS integration enabling hardware-backed Digital Signature Certificate (DSC) signing over USB Type-C and PKCS#11.',
        overview:
            'DSC Token is a specialized mobile SDK and native integration enabling legally compliant, hardware-backed digital signatures directly from mobile devices using USB Type-C cryptographic tokens and PKCS#11 libraries.',
        problemStatement:
            'Government officials and enterprise approvers traditionally relied on desktop computers to sign documents with USB hardware cryptographic tokens. Bringing PKCS#11 token signing to mobile required deep native hardware and security engineering.',
        contributions: [
          'Engineered USB Type-C hardware token detection and communication layer.',
          'Integrated native PKCS#11 cryptographic libraries for Android and iOS.',
          'Implemented X.509 certificate discovery, inspection, and management.',
          'Built secure PIN authentication and hardware-bound signing architecture.',
        ],
        technicalHighlights: [
          'Direct hardware-backed private key operations — private keys never leave the USB token.',
          'Platform-channel bridge exposing low-level PKCS#11 C/native calls cleanly to mobile apps.',
          'Robust USB-C attach/detach lifecycle handling and PIN retry lockout protection.',
          'Reusable signing SDK architecture tailored for enterprise and e-governance workflows.',
        ],
        cardTags: ['PKCS#11', 'USB-C', 'Security'],
        fullTechStack: [
          'PKCS#11',
          'USB Type-C',
          'Android (Kotlin/Java)',
          'iOS Native Bridge',
          'Flutter Platform Channels',
          'X.509 Certificates',
        ],
        mockupType: ProjectMockupType.dscToken,
        isFeatured: false,
        supportsAndroid: true,
        supportsIos: true,
        architectureFlow: [
          ArchitectureStep(
            title: 'USB-C Token Attach',
            subtitle: 'Hardware enumeration & OS USB permission handshake',
          ),
          ArchitectureStep(
            title: 'PKCS#11 Bridge',
            subtitle: 'Native cryptographic session & slot initialization',
          ),
          ArchitectureStep(
            title: 'PIN & Cert Selection',
            subtitle: 'Secure user PIN verification & X.509 certificate binding',
          ),
          ArchitectureStep(
            title: 'Hardware Signing',
            subtitle: 'Document hash signed inside token, returning valid signature',
          ),
        ],
      ),
      ProjectModel(
        id: 'gis-survey-applications',
        slug: 'gis-survey-applications',
        indexLabel: '05',
        title: 'GIS Survey Applications',
        shortSubtitle: 'Multi-domain dynamic survey suite',
        client: 'Forestry, Healthcare, Social Welfare & Telecom',
        statusBadge: 'Multiple Deployments',
        category: ProjectCategory.gis,
        summary:
            'A configurable suite of offline-first GIS survey applications powering dynamic API-driven field data collection across five industry domains.',
        overview:
            'Designed and delivered a reusable dynamic GIS survey engine deployed across forestry, healthcare, social welfare, telecommunications, and private-sector initiatives — allowing teams to configure and deploy new field surveys without shipping app updates.',
        problemStatement:
            'Building bespoke survey apps for every department led to duplicated effort and slow turnaround. Organizations needed a single, offline-capable GIS survey engine driven dynamically by backend schemas.',
        contributions: [
          'Architected an API-driven dynamic form engine supporting 8 configurable question types.',
          'Implemented offline-first data capture with local SQLite persistence and batch sync.',
          'Integrated GIS spatial capture (points, polygons, GPS accuracy thresholds).',
          'Delivered reusable modular components adopted across multiple client deployments.',
        ],
        technicalHighlights: [
          '8 configurable question types including conditional logic, media capture, and GPS coordinates.',
          'Zero-loss offline storage with resumable draft surveys and background sync.',
          'Seamless GIS layer overlays to verify field sampling locations in real time.',
          'Proven across forestry, healthcare, social welfare, telecom, and enterprise rollouts.',
        ],
        cardTags: ['GIS', 'Offline-First', 'Dynamic Forms'],
        fullTechStack: [
          'Flutter',
          'Android',
          'GIS Integration',
          'REST API',
          'SQLite',
          'Dynamic Schema Engine',
        ],
        mockupType: ProjectMockupType.gisSurvey,
        isFeatured: false,
        supportsAndroid: true,
        supportsIos: true,
        architectureFlow: [
          ArchitectureStep(
            title: 'Dynamic Schema Fetch',
            subtitle: 'Download API-driven survey definitions & 8 question types',
          ),
          ArchitectureStep(
            title: 'Spatial Field Capture',
            subtitle: 'Collect GPS points, forms & attachments completely offline',
          ),
          ArchitectureStep(
            title: 'Local Validation',
            subtitle: 'Schema validation & encrypted SQLite draft persistence',
          ),
          ArchitectureStep(
            title: 'Batch Sync',
            subtitle: 'Delta upload to GIS server when network is restored',
          ),
        ],
      ),
    ];
  }

  @override
  List<ProjectModel> getFeaturedProjects() =>
      getAllProjects().where((p) => p.isFeatured).toList(growable: false);

  @override
  ProjectModel? getProjectBySlug(String slug) {
    for (final project in getAllProjects()) {
      if (project.slug == slug) return project;
    }
    return null;
  }

  @override
  List<SkillCategoryModel> getSkillCategories() {
    return const [
      SkillCategoryModel(
        title: 'Mobile Development',
        subtitle: 'Cross-platform & native Android engineering',
        icon: Icons.smartphone_outlined,
        skills: ['Flutter', 'Dart', 'Kotlin', 'Java', 'Android', 'iOS'],
      ),
      SkillCategoryModel(
        title: 'Architecture & State',
        subtitle: 'Scalable, testable app foundations',
        icon: Icons.account_tree_outlined,
        skills: ['Clean Architecture', 'MVVM', 'Provider', 'BLoC', 'Cubit', 'Riverpod'],
      ),
      SkillCategoryModel(
        title: 'Backend & Data',
        subtitle: 'Reliable APIs, local storage & messaging',
        icon: Icons.cloud_outlined,
        skills: ['REST APIs', 'Firebase', 'FCM', 'SQLite', 'JSON', 'Dio'],
      ),
      SkillCategoryModel(
        title: 'Specialized Engineering',
        subtitle: 'Domain-critical GIS & hardware security',
        icon: Icons.security_outlined,
        skills: ['Offline-first', 'GIS', 'GeoServer', 'WMS/WFS', 'PKCS#11', 'USB-C'],
      ),
      SkillCategoryModel(
        title: 'Tools & Delivery',
        subtitle: 'End-to-end release & engineering workflow',
        icon: Icons.rocket_launch_outlined,
        skills: ['Git', 'GitHub', 'Android Studio', 'Xcode', 'CI/CD', 'Store Releases'],
      ),
    ];
  }

  @override
  List<ExperienceModel> getExperiences() {
    return const [
      ExperienceModel(
        company: 'GISFY PRIVATE LIMITED',
        role: 'Software Engineer – Mobile',
        period: 'August 2022 – Present',
        location: 'Hyderabad, India',
        isCurrent: true,
        summary:
            'Leading end-to-end Flutter and native mobile development across government technology, GIS forestry monitoring, healthcare platforms, and hardware-backed digital signing systems.',
        responsibilities: [
          'End-to-end mobile application development from architecture to production release.',
          'Modular application architecture design using MVVM, Clean Architecture, Provider, BLoC, and Riverpod.',
          'Production deployment and release lifecycle management for Google Play Store and Apple App Store.',
          'Security audit remediation, RBAC implementation, and secure API integration.',
          'Reusable Flutter component library and dynamic GIS survey engine development.',
          'Cross-functional team collaboration, technical mentorship, and code reviews.',
        ],
        highlights: [
          '20K+ public app downloads across live Play Store & App Store products',
          '10K+ additional enterprise & government field users',
          'Delivered AP DigiVerify, RECAP4NDC (FMPS), I Am Still Alive, DSC Token SDK & GIS Survey Suite',
        ],
      ),
    ];
  }

  @override
  List<EducationModel> getEducation() {
    return const [
      EducationModel(
        degree: 'Bachelor of Technology — Information Technology',
        institution: 'Guru Jambheshwar University of Science and Technology',
        period: 'August 2017 – October 2021',
        location: 'Hisar, Haryana, India',
      ),
    ];
  }
}
