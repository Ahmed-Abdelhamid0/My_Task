class Model {
  final String title;
  final String category;

  Model({
    required this.title,
    required this.category,
  });

  factory Model.fromJson(Map<String, dynamic> json) {
    return Model(
      title: json['title'],
      category: json['category'],
    );
  }
}
