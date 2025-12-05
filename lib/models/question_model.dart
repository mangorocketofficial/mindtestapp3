import 'answer_model.dart';

class QuestionModel {
  final String id;
  final String text;
  final double weight;
  final List<AnswerModel> answers;

  QuestionModel({
    required this.id,
    required this.text,
    required this.weight,
    required this.answers,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'] as String,
      text: json['text'] as String,
      weight: (json['weight'] as num).toDouble(),
      answers: (json['answers'] as List)
          .map((answer) => AnswerModel.fromJson(answer as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'weight': weight,
      'answers': answers.map((answer) => answer.toJson()).toList(),
    };
  }
}
