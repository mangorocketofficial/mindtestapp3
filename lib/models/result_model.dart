class ResultModel {
  final String id;
  final String title;
  final String shortTitle;
  final String description;
  final String image;
  final List<String> primaryTags;
  final double requiredScore;
  final List<String> traits;
  final String shareMessage;

  ResultModel({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.description,
    required this.image,
    required this.primaryTags,
    required this.requiredScore,
    required this.traits,
    required this.shareMessage,
  });

  factory ResultModel.fromJson(Map<String, dynamic> json) {
    return ResultModel(
      id: json['id'] as String,
      title: json['title'] as String,
      shortTitle: json['shortTitle'] as String,
      description: json['description'] as String,
      image: json['image'] as String,
      primaryTags: List<String>.from(json['primaryTags'] as List),
      requiredScore: (json['requiredScore'] as num).toDouble(),
      traits: List<String>.from(json['traits'] as List),
      shareMessage: json['shareMessage'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'shortTitle': shortTitle,
      'description': description,
      'image': image,
      'primaryTags': primaryTags,
      'requiredScore': requiredScore,
      'traits': traits,
      'shareMessage': shareMessage,
    };
  }
}
