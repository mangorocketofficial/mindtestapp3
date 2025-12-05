class TestInfoModel {
  final String id;
  final String title;
  final String icon;
  final String thumbnail;
  final String description;
  final int questionCount;
  final List<int> adPositions;

  TestInfoModel({
    required this.id,
    required this.title,
    required this.icon,
    required this.thumbnail,
    required this.description,
    required this.questionCount,
    required this.adPositions,
  });

  factory TestInfoModel.fromJson(Map<String, dynamic> json) {
    return TestInfoModel(
      id: json['id'] as String,
      title: json['title'] as String,
      icon: json['icon'] as String,
      thumbnail: json['thumbnail'] as String,
      description: json['description'] as String,
      questionCount: json['questionCount'] as int,
      adPositions: List<int>.from(json['adPositions'] as List? ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'icon': icon,
      'thumbnail': thumbnail,
      'description': description,
      'questionCount': questionCount,
      'adPositions': adPositions,
    };
  }
}
