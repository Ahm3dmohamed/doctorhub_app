import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Centralized border radius design tokens.
abstract class AppRadius {
  static double get r8 => 8.r;
  static double get r12 => 12.r;
  static double get r16 => 16.r;
  static double get r18 => 18.r;
  static double get r20 => 20.r;

  static BorderRadius get border8 => BorderRadius.circular(r8);
  static BorderRadius get border12 => BorderRadius.circular(r12);
  static BorderRadius get border16 => BorderRadius.circular(r16);
  static BorderRadius get border20 => BorderRadius.circular(r20);
}
