import 'package:flutter/material.dart';

/// Represents a key proof metric displayed in the Hero section.
class StatMetricModel {
  const StatMetricModel({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;
}

/// Core engineer profile metadata.
class ProfileModel {
  const ProfileModel({
    required this.name,
    required this.brandLabel,
    required this.eyebrow,
    required this.roleTitle,
    required this.heroHeadlinePrefix,
    required this.heroHeadlineAccent,
    required this.heroSubheadline,
    required this.aboutHeadline,
    required this.aboutBio,
    required this.engineeringPhilosophy,
    required this.email,
    required this.linkedInUrl,
    required this.location,
    required this.availabilityLabel,
    required this.metrics,
    required this.coreDomains,
  });

  final String name;
  final String brandLabel;
  final String eyebrow;
  final String roleTitle;
  final String heroHeadlinePrefix;
  final String heroHeadlineAccent;
  final String heroSubheadline;
  final String aboutHeadline;
  final String aboutBio;
  final List<String> engineeringPhilosophy;
  final String email;
  final String linkedInUrl;
  final String location;
  final String availabilityLabel;
  final List<StatMetricModel> metrics;
  final List<String> coreDomains;
}
