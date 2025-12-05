import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = 'Personality Test';
  static const String appVersion = '1.0.0';

  // Test IDs
  static const String ramenTestId = 'ramen_persona';
  static const String kakaoTestId = 'kakaotalk_type';
  static const String officeTestId = 'office_animal';

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);

  // Padding and Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingExtraLarge = 32.0;

  // Border Radius
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 16.0;
  static const double borderRadiusLarge = 24.0;

  // Test Card Colors (Gradients)
  static const List<Color> ramenGradient = [
    Color(0xFFFF6B6B),
    Color(0xFFFFE66D),
  ];

  static const List<Color> kakaoGradient = [
    Color(0xFFFEE500),
    Color(0xFFFFD43B),
  ];

  static const List<Color> officeGradient = [
    Color(0xFF4ECDC4),
    Color(0xFF44A08D),
  ];

  // Text Styles
  static const TextStyle titleLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

  // Helper function to get gradient by test ID
  static List<Color> getGradientByTestId(String testId) {
    switch (testId) {
      case ramenTestId:
        return ramenGradient;
      case kakaoTestId:
        return kakaoGradient;
      case officeTestId:
        return officeGradient;
      default:
        return [Colors.blue, Colors.purple];
    }
  }
}
