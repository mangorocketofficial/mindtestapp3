class AnswerModel {
  final String id;
  final String text;
  final Map<String, double> tags;

  AnswerModel({
    required this.id,
    required this.text,
    required this.tags,
  });

  factory AnswerModel.fromJson(Map<String, dynamic> json) {
    return AnswerModel(
      id: json['id'] as String,
      text: json['text'] as String,
      tags: (json['tags'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, (value as num).toDouble()),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'tags': tags,
    };
  }
}
