import 'package:flutter/material.dart';
import '../models/test_info_model.dart';
import '../utils/constants.dart';

class TestCard extends StatelessWidget {
  final TestInfoModel testInfo;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const TestCard({
    super.key,
    required this.testInfo,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: AppConstants.paddingLarge,
          vertical: AppConstants.paddingMedium,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
          boxShadow: [
            BoxShadow(
              color: gradientColors[0].withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Test Icon
              Text(
                testInfo.icon,
                style: const TextStyle(fontSize: 64),
              ),
              const SizedBox(height: AppConstants.paddingMedium),

              // Test Title
              Text(
                testInfo.title,
                style: AppConstants.titleMedium.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.paddingSmall),

              // Test Description
              Text(
                testInfo.description,
                style: AppConstants.bodyMedium.copyWith(
                  color: Colors.white.withOpacity(0.9),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.paddingMedium),

              // Question Count Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingMedium,
                  vertical: AppConstants.paddingSmall,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(
                    AppConstants.borderRadiusMedium,
                  ),
                ),
                child: Text(
                  '${testInfo.questionCount}개 질문',
                  style: AppConstants.bodySmall.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingMedium),

              // Start Button
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingExtraLarge,
                  vertical: AppConstants.paddingMedium,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(
                    AppConstants.borderRadiusLarge,
                  ),
                ),
                child: Text(
                  '테스트 시작하기',
                  style: AppConstants.bodyLarge.copyWith(
                    color: gradientColors[0],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
