import 'package:flutter/material.dart';

/// Represents a grouped category of technical skills.
class SkillCategoryModel {
  const SkillCategoryModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.skills,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> skills;
}
