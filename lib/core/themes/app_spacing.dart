import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Centralized spacing design tokens for responsive padding, margin, and gaps.
abstract class AppSpacing {
  static double get s4 => 4.h;
  static double get s6 => 6.h;
  static double get s8 => 8.h;
  static double get s10 => 10.h;
  static double get s12 => 12.h;
  static double get s14 => 14.h;
  static double get s16 => 16.h;
  static double get s20 => 20.h;
  static double get s24 => 24.h;
  static double get s28 => 28.h;
  static double get s32 => 32.h;
  static double get s35 => 35.h;
  static double get s37 => 37.h;
  static double get s40 => 40.h;
  static double get s48 => 48.h;

  static EdgeInsets get outerPadding =>
      EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h);

  static EdgeInsets get pagePadding =>
      EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h);
}
