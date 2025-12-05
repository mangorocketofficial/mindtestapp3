import 'package:flutter/material.dart';
import '../models/test_model.dart';
import '../services/test_service.dart';

class HomeProvider with ChangeNotifier {
  List<TestModel> _tests = [];
  bool _isLoading = false;
  String? _error;
  int _currentTestIndex = 0;

  // Getters
  List<TestModel> get tests => _tests;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get currentTestIndex => _currentTestIndex;
  bool get hasTests => _tests.isNotEmpty;
  TestModel? get currentTest =>
      hasTests && _currentTestIndex < _tests.length
          ? _tests[_currentTestIndex]
          : null;

  /// Loads all available tests
  Future<void> loadTests() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _tests = await TestService.loadAllTests();
      _error = null;
    } catch (e) {
      _error = 'Failed to load tests: $e';
      _tests = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Changes the current test index (for swipe navigation)
  void setCurrentTestIndex(int index) {
    if (index >= 0 && index < _tests.length) {
      _currentTestIndex = index;
      notifyListeners();
    }
  }

  /// Gets a test by its ID
  TestModel? getTestById(String testId) {
    try {
      return _tests.firstWhere((test) => test.testInfo.id == testId);
    } catch (e) {
      return null;
    }
  }

  /// Refreshes the test list
  Future<void> refreshTests() async {
    await loadTests();
  }
}
