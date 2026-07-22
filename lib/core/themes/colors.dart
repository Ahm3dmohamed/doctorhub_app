import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryColor = Color(0xFF247CFF);
  static const Color primaryHover = Color(0xFF1E6BE3);
  static const Color grayColor = Color(0xFF757575);
  static const Color subtleText = Color(0xFF9E9E9E);
  static const Color scaffoldBackgroundColor = Color(0xFFFDFDFD);

  static const Color inputFillColor = Color(0xFFF8F9FD);
  static const Color inputBorderColor = Color(0xFFE0E0E0);
  static const Color inputFocusedBorderColor = Color(0xFF247CFF);
  static const Color inputErrorBorderColor = Color(0xFFFF4D4F);

  static const Color socialButtonBg = Color(0xFFF8F9FD);
  static const Color socialButtonBorder = Color(0xFFE8ECF4);

  static const Color textPrimary = Color(0xFF242424);
  static const Color textSecondary = Color(0xFF757575);

  static const MaterialColor _vividGreen = MaterialColor(0xFF94EC97, {
    10: Color(0xFFE0FDE1),
    20: Color(0xFFD1FBD3),
    30: Color(0xFFBDF7BF),
  });

  static const MaterialColor _white = MaterialColor(0xFFF9F9F9, {
    10: Color(0xFFFEFEFE),
    20: Color(0xFFFDFDFD),
    30: Color(0xFFFCFCFC),
    40: Color(0xFFFBFBFB),
    50: Color(0xFFFAFAFA),
    60: Color(0xFFCFCFCF),
    70: Color(0xFFA6A6A6),
    80: Color(0xFF7D7D7D),
    90: Color(0xFF535353),
    100: Color(0xFF323232),
  });

  static const MaterialColor _mainColor = MaterialColor(0xFFD21E6A, {
    10: Color(0xFFF6D2E1),
    20: Color(0xFFF0B4CD),
    30: Color(0xFFE88EB4),
    40: Color(0xFFE1699C),
    50: Color(0xFFD94483),
    60: Color(0xFFAF1958),
    70: Color(0xFF8C1447),
    80: Color(0xFF690F35),
    90: Color(0xFF460A23),
    100: Color(0xFF2A0615),
  });

  static const MaterialColor _black = MaterialColor(0xFF000000, {
    10: Color(0xFFCECFD0),
    20: Color(0xFFAEAFB1),
    30: Color(0xFF85878A),
    40: Color(0xFF5D6063),
    50: Color(0xFF35383C),
    60: Color(0xFF0A0D12),
    70: Color(0xFF080B0E),
    80: Color(0xFF06080B),
    90: Color(0xFF040507),
    100: Color(0xFF020304),
  });

  static MaterialColor get white => _white;
  static MaterialColor get mainColor => _mainColor;
  static MaterialColor get black => _black;
  static Color get transparent => Colors.transparent;
  static MaterialColor get vividGreen => _vividGreen;
}
