class NewsCategory {
  final int id;
  final String name;

  NewsCategory({required this.id, required this.name});

  factory NewsCategory.fromJson(Map<String, dynamic> json) {
    return NewsCategory(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }
}
