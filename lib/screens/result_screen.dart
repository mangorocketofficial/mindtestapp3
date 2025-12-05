import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/test_provider.dart';
import '../services/share_service.dart';
import '../widgets/gradient_button.dart';
import '../utils/constants.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Consumer<TestProvider>(
        builder: (context, testProvider, child) {
          final result = testProvider.testResult;
          final test = testProvider.currentTest;

          if (result == null || test == null) {
            return const Center(
              child: Text('결과를 불러올 수 없습니다'),
            );
          }

          final gradientColors = AppConstants.getGradientByTestId(
            test.testInfo.id,
          );

          return SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header
                    Text(
                      '테스트 완료!',
                      style: AppConstants.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),
                    Text(
                      '당신의 결과는...',
                      style: AppConstants.bodyMedium.copyWith(
                        color: Colors.grey.shade600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppConstants.paddingExtraLarge),

                    // Result card
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: gradientColors,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(
                          AppConstants.borderRadiusLarge,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: gradientColors[0].withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(
                        AppConstants.paddingExtraLarge,
                      ),
                      child: Column(
                        children: [
                          // Result title with icon
                          Text(
                            test.testInfo.icon,
                            style: const TextStyle(fontSize: 64),
                          ),
                          const SizedBox(height: AppConstants.paddingMedium),
                          Text(
                            result.title,
                            style: AppConstants.titleMedium.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppConstants.paddingSmall),
                          Text(
                            result.shortTitle,
                            style: AppConstants.bodyMedium.copyWith(
                              color: Colors.white.withOpacity(0.9),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingLarge),

                    // Description card
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          AppConstants.borderRadiusLarge,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(
                        AppConstants.paddingLarge,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '설명',
                            style: AppConstants.titleMedium,
                          ),
                          const SizedBox(height: AppConstants.paddingMedium),
                          Text(
                            result.description,
                            style: AppConstants.bodyMedium.copyWith(
                              height: 1.6,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingLarge),

                    // Traits card
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          AppConstants.borderRadiusLarge,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(
                        AppConstants.paddingLarge,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '특징',
                            style: AppConstants.titleMedium,
                          ),
                          const SizedBox(height: AppConstants.paddingMedium),
                          ...result.traits.map(
                            (trait) => Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: AppConstants.paddingSmall / 2,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                      top: 8,
                                      right: AppConstants.paddingSmall,
                                    ),
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: gradientColors[0],
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      trait,
                                      style: AppConstants.bodyMedium.copyWith(
                                        color: Colors.grey.shade700,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingExtraLarge),

                    // Share button
                    GradientButton(
                      text: '결과 공유하기',
                      gradientColors: gradientColors,
                      onPressed: () {
                        ShareService.shareResult(
                          result: result,
                          testTitle: test.testInfo.title,
                        );
                      },
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    // Retry button
                    OutlinedButton(
                      onPressed: () {
                        testProvider.resetTest();
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppConstants.paddingMedium,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppConstants.borderRadiusLarge,
                          ),
                        ),
                        side: BorderSide(
                          color: gradientColors[0],
                          width: 2,
                        ),
                      ),
                      child: Text(
                        '다시 하기',
                        style: AppConstants.bodyLarge.copyWith(
                          color: gradientColors[0],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    // Home button
                    TextButton(
                      onPressed: () {
                        testProvider.clearTest();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      child: Text(
                        '다른 테스트 하기',
                        style: AppConstants.bodyMedium.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
