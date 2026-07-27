import 'package:flutter/material.dart';

/// Domain model representing a medical speciality with display properties.
///
/// A single model is shared by both the home-screen horizontal list
/// and the full-page speciality grid.
class SpecialityModel {
  const SpecialityModel({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });

  final String title;
  final IconData icon;
  final Color iconColor;

  /// Background color of the circular icon container.
  final Color bgColor;
}
