import 'package:flutter/material.dart';
import '../models/test_model.dart';
import '../models/answer_model.dart';
import '../models/result_model.dart';
import '../services/test_service.dart';
import '../services/scoring_service.dart';

class TestProvider with ChangeNotifier {
  // Current test data
  TestModel? _currentTest;
  List<AnswerModel> _selectedAnswers = [];
  int _currentQuestionIndex = 0;
  ResultModel? _testResult;
  bool _isLoading = false;
  String? _error;

  // Getters
  TestModel? get currentTest => _currentTest;
  List<AnswerModel> get selectedAnswers => _selectedAnswers;
  int get currentQuestionIndex => _currentQuestionIndex;
  ResultModel? get testResult => _testResult;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasStartedTest => _currentTest != null;
  bool get isTestComplete => _currentTest != null &&
      _selectedAnswers.length == _currentTest!.questions.length;
  int get totalQuestions => _currentTest?.questions.length ?? 0;
  double get progress => totalQuestions > 0
      ? _currentQuestionIndex / totalQuestions
      : 0.0;

  /// Starts a test by loading it from assets
  Future<void> startTest(String testId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentTest = await TestService.getTestById(testId);

      if (_currentTest == null) {
        throw Exception('Test not found: $testId');
      }

      _selectedAnswers = [];
      _currentQuestionIndex = 0;
      _testResult = null;
      _error = null;
    } catch (e) {
      _error = e.toString();
      _currentTest = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Selects an answer for the current question
  void selectAnswer(AnswerModel answer) {
    if (_currentTest == null) return;

    // Add answer to the list
    if (_currentQuestionIndex < _selectedAnswers.length) {
      // Update existing answer
      _selectedAnswers[_currentQuestionIndex] = answer;
    } else {
      // Add new answer
      _selectedAnswers.add(answer);
    }

    notifyListeners();
  }

  /// Moves to the next question
  void nextQuestion() {
    if (_currentTest == null) return;

    if (_currentQuestionIndex < _currentTest!.questions.length - 1) {
      _currentQuestionIndex++;
      notifyListeners();
    }
  }

  /// Moves to the previous question
  void previousQuestion() {
    if (_currentQuestionIndex > 0) {
      _currentQuestionIndex--;
      notifyListeners();
    }
  }

  /// Goes to a specific question index
  void goToQuestion(int index) {
    if (_currentTest == null) return;

    if (index >= 0 && index < _currentTest!.questions.length) {
      _currentQuestionIndex = index;
      notifyListeners();
    }
  }

  /// Calculates and stores the test result
  void calculateResult() {
    if (_currentTest == null || !isTestComplete) return;

    _testResult = ScoringService.calculateResult(
      questions: _currentTest!.questions,
      selectedAnswers: _selectedAnswers,
      resultTypes: _currentTest!.resultTypes,
    );

    notifyListeners();
  }

  /// Resets the test to start over
  void resetTest() {
    _currentQuestionIndex = 0;
    _selectedAnswers = [];
    _testResult = null;
    notifyListeners();
  }

  /// Clears all test data
  void clearTest() {
    _currentTest = null;
    _selectedAnswers = [];
    _currentQuestionIndex = 0;
    _testResult = null;
    _error = null;
    notifyListeners();
  }

  /// Gets the current question
  dynamic get currentQuestion {
    if (_currentTest == null ||
        _currentQuestionIndex >= _currentTest!.questions.length) {
      return null;
    }
    return _currentTest!.questions[_currentQuestionIndex];
  }

  /// Checks if an answer is selected for the current question
  bool get isCurrentQuestionAnswered {
    return _currentQuestionIndex < _selectedAnswers.length;
  }

  /// Gets detailed scoring information (for debugging)
  Map<String, double> getDetailedScores() {
    if (_currentTest == null || _selectedAnswers.isEmpty) {
      return {};
    }

    return ScoringService.getDetailedTagScores(
      questions: _currentTest!.questions,
      selectedAnswers: _selectedAnswers,
    );
  }
}
