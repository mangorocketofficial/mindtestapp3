import 'test_info_model.dart';
import 'question_model.dart';
import 'result_model.dart';

class TestModel {
  final String version;
  final TestInfoModel testInfo;
  final List<QuestionModel> questions;
  final List<ResultModel> resultTypes;
  final Map<String, String> tagDefinitions;

  TestModel({
    required this.version,
    required this.testInfo,
    required this.questions,
    required this.resultTypes,
    required this.tagDefinitions,
  });

  factory TestModel.fromJson(Map<String, dynamic> json) {
    return TestModel(
      version: json['version'] as String,
      testInfo: TestInfoModel.fromJson(json['testInfo'] as Map<String, dynamic>),
      questions: (json['questions'] as List)
          .map((question) => QuestionModel.fromJson(question as Map<String, dynamic>))
          .toList(),
      resultTypes: (json['resultTypes'] as List)
          .map((result) => ResultModel.fromJson(result as Map<String, dynamic>))
          .toList(),
      tagDefinitions: Map<String, String>.from(json['tagDefinitions'] as Map? ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'version': version,
      'testInfo': testInfo.toJson(),
      'questions': questions.map((question) => question.toJson()).toList(),
      'resultTypes': resultTypes.map((result) => result.toJson()).toList(),
      'tagDefinitions': tagDefinitions,
    };
  }
}
