import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/test_model.dart';

class TestService {
  static const String _test1Path = 'assets/test1.json';
  static const String _test2Path = 'assets/test2.json';
  static const String _test3Path = 'assets/test3.json';

  /// Loads all available tests
  static Future<List<TestModel>> loadAllTests() async {
    try {
      final tests = await Future.wait([
        loadTest(_test1Path),
        loadTest(_test2Path),
        loadTest(_test3Path),
      ]);
      return tests;
    } catch (e) {
      throw Exception('Failed to load tests: $e');
    }
  }

  /// Loads a specific test from JSON file
  static Future<TestModel> loadTest(String assetPath) async {
    try {
      final String jsonString = await rootBundle.loadString(assetPath);
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      return TestModel.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load test from $assetPath: $e');
    }
  }

  /// Loads test 1
  static Future<TestModel> loadTest1() async {
    return loadTest(_test1Path);
  }

  /// Loads test 2
  static Future<TestModel> loadTest2() async {
    return loadTest(_test2Path);
  }

  /// Loads test 3
  static Future<TestModel> loadTest3() async {
    return loadTest(_test3Path);
  }

  /// Gets test by ID
  static Future<TestModel?> getTestById(String testId) async {
    final tests = await loadAllTests();
    try {
      return tests.firstWhere((test) => test.testInfo.id == testId);
    } catch (e) {
      return null;
    }
  }
}
