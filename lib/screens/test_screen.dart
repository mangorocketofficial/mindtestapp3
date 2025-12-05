import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/test_provider.dart';
import '../widgets/custom_progress_indicator.dart';
import '../widgets/answer_button.dart';
import '../widgets/gradient_button.dart';
import '../utils/constants.dart';
import 'result_screen.dart';

class TestScreen extends StatefulWidget {
  final String testId;

  const TestScreen({
    super.key,
    required this.testId,
  });

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  @override
  void initState() {
    super.initState();
    // Start the test when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TestProvider>().startTest(widget.testId);
    });
  }

  void _handleAnswerSelection(TestProvider provider, int answerIndex) {
    final question = provider.currentQuestion;
    if (question == null) return;

    final answer = question.answers[answerIndex];
    provider.selectAnswer(answer);

    // Wait a bit for animation, then move to next question or show result
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;

      if (provider.currentQuestionIndex <
          provider.totalQuestions - 1) {
        provider.nextQuestion();
      } else {
        // Last question answered, calculate result and navigate
        provider.calculateResult();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const ResultScreen(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('테스트 종료'),
                content: const Text('테스트를 중단하시겠습니까?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('계속하기'),
                  ),
                  TextButton(
                    onPressed: () {
                      context.read<TestProvider>().clearTest();
                      Navigator.pop(context); // Close dialog
                      Navigator.pop(context); // Close test screen
                    },
                    child: const Text(
                      '종료',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      body: Consumer<TestProvider>(
        builder: (context, testProvider, child) {
          if (testProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (testProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red.shade300,
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),
                  Text(
                    '오류가 발생했습니다',
                    style: AppConstants.titleMedium,
                  ),
                  const SizedBox(height: AppConstants.paddingSmall),
                  Text(
                    testProvider.error!,
                    style: AppConstants.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          if (!testProvider.hasStartedTest) {
            return const Center(
              child: Text('테스트를 불러오는 중...'),
            );
          }

          final question = testProvider.currentQuestion;
          if (question == null) {
            return const Center(
              child: Text('질문을 찾을 수 없습니다'),
            );
          }

          final gradientColors = AppConstants.getGradientByTestId(
            testProvider.currentTest!.testInfo.id,
          );

          return SafeArea(
            child: Column(
              children: [
                // Progress indicator
                CustomProgressIndicator(
                  currentStep: testProvider.currentQuestionIndex + 1,
                  totalSteps: testProvider.totalQuestions,
                  gradientColors: gradientColors,
                ),
                const SizedBox(height: AppConstants.paddingLarge),

                // Question content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppConstants.paddingLarge),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Question text
                        Container(
                          padding: const EdgeInsets.all(
                            AppConstants.paddingExtraLarge,
                          ),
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
                          child: Text(
                            question.text,
                            style: AppConstants.titleMedium.copyWith(
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: AppConstants.paddingExtraLarge),

                        // Answer options
                        ...List.generate(
                          question.answers.length,
                          (index) {
                            final answer = question.answers[index];
                            final isSelected = testProvider
                                    .isCurrentQuestionAnswered &&
                                testProvider.selectedAnswers[
                                            testProvider.currentQuestionIndex]
                                        .id ==
                                    answer.id;

                            return Padding(
                              padding: const EdgeInsets.only(
                                bottom: AppConstants.paddingMedium,
                              ),
                              child: AnswerButton(
                                text: answer.text,
                                isSelected: isSelected,
                                gradientColors: gradientColors,
                                onPressed: () => _handleAnswerSelection(
                                  testProvider,
                                  index,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                // Navigation buttons (optional - auto-advances)
                if (testProvider.isCurrentQuestionAnswered)
                  Padding(
                    padding: const EdgeInsets.all(AppConstants.paddingLarge),
                    child: Row(
                      children: [
                        if (testProvider.currentQuestionIndex > 0)
                          Expanded(
                            child: OutlinedButton(
                              onPressed: testProvider.previousQuestion,
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppConstants.paddingMedium,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.borderRadiusMedium,
                                  ),
                                ),
                              ),
                              child: const Text('이전'),
                            ),
                          ),
                        if (testProvider.currentQuestionIndex > 0)
                          const SizedBox(width: AppConstants.paddingMedium),
                        Expanded(
                          child: GradientButton(
                            text: testProvider.currentQuestionIndex <
                                    testProvider.totalQuestions - 1
                                ? '다음'
                                : '결과 보기',
                            gradientColors: gradientColors,
                            onPressed: () {
                              if (testProvider.currentQuestionIndex <
                                  testProvider.totalQuestions - 1) {
                                testProvider.nextQuestion();
                              } else {
                                testProvider.calculateResult();
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const ResultScreen(),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
