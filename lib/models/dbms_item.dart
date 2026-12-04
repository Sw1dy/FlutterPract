import 'package:flutter/material.dart';

class DbmsItem {
  final IconData icon;
  final String title;
  final String description;
  final String fullDescription;
  final String logoAsset;

  const DbmsItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.fullDescription,
    required this.logoAsset,
  });
}