import '../models/answer_model.dart';
import '../models/question_model.dart';
import '../models/result_model.dart';

class ScoringService {
  /// Calculates the personality result based on selected answers
  ///
  /// Algorithm:
  /// 1. For each answer, get all tags with their point values
  /// 2. Multiply tag points by question weight
  /// 3. Accumulate all tag scores across all questions
  /// 4. Return the result type with the highest matching score
  static ResultModel calculateResult({
    required List<QuestionModel> questions,
    required List<AnswerModel> selectedAnswers,
    required List<ResultModel> resultTypes,
  }) {
    // Step 1: Calculate tag scores
    Map<String, double> tagScores = {};

    for (int i = 0; i < questions.length; i++) {
      final question = questions[i];
      final answer = selectedAnswers[i];
      final weight = question.weight;

      // Accumulate tag scores with question weight
      answer.tags.forEach((tag, points) {
        tagScores[tag] = (tagScores[tag] ?? 0.0) + (points * weight);
      });
    }

    // Step 2: Calculate result type scores
    Map<ResultModel, double> resultScores = {};

    for (var resultType in resultTypes) {
      double score = 0.0;

      // Sum up scores for all primary tags of this result type
      for (var tag in resultType.primaryTags) {
        score += tagScores[tag] ?? 0.0;
      }

      resultScores[resultType] = score;
    }

    // Step 3: Find the result type with the highest score
    ResultModel? topResult;
    double highestScore = -1;

    resultScores.forEach((result, score) {
      if (score > highestScore) {
        highestScore = score;
        topResult = result;
      }
    });

    // Return the top result (there should always be one)
    return topResult ?? resultTypes.first;
  }

  /// Calculates detailed tag scores for debugging or analytics
  static Map<String, double> getDetailedTagScores({
    required List<QuestionModel> questions,
    required List<AnswerModel> selectedAnswers,
  }) {
    Map<String, double> tagScores = {};

    for (int i = 0; i < questions.length; i++) {
      final question = questions[i];
      final answer = selectedAnswers[i];
      final weight = question.weight;

      answer.tags.forEach((tag, points) {
        tagScores[tag] = (tagScores[tag] ?? 0.0) + (points * weight);
      });
    }

    return tagScores;
  }

  /// Gets a breakdown of scores for all result types
  static Map<ResultModel, double> getAllResultScores({
    required List<QuestionModel> questions,
    required List<AnswerModel> selectedAnswers,
    required List<ResultModel> resultTypes,
  }) {
    Map<String, double> tagScores = getDetailedTagScores(
      questions: questions,
      selectedAnswers: selectedAnswers,
    );

    Map<ResultModel, double> resultScores = {};

    for (var resultType in resultTypes) {
      double score = 0.0;
      for (var tag in resultType.primaryTags) {
        score += tagScores[tag] ?? 0.0;
      }
      resultScores[resultType] = score;
    }

    return resultScores;
  }
}
