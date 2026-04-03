class NewsArticle {
  final int id;
  final String title;
  final String excerpt;
  final String content;
  final String imageUrl;
  final DateTime publishedAt;
  final List<int> categoryIds;
  final String link;

  NewsArticle({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.content,
    required this.imageUrl,
    required this.publishedAt,
    required this.categoryIds,
    required this.link,
  });

  factory NewsArticle.fromWordPress(Map<String, dynamic> json) {
    final embedded = json['_embedded'] as Map<String, dynamic>?;
    final media = embedded?['wp:featuredmedia'] as List<dynamic>?;
    final mediaUrl = (media != null && media.isNotEmpty)
        ? (media.first['source_url'] as String? ?? '')
        : '';

    return NewsArticle(
      id: json['id'] as int,
      title: (json['title']?['rendered'] as String?) ?? '',
      excerpt: (json['excerpt']?['rendered'] as String?) ?? '',
      content: (json['content']?['rendered'] as String?) ?? '',
      imageUrl: mediaUrl,
      publishedAt:
          DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
      categoryIds: (json['categories'] as List<dynamic>? ?? [])
          .map((e) => e as int)
          .toList(),
      link: (json['link'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'excerpt': excerpt,
        'content': content,
        'imageUrl': imageUrl,
        'publishedAt': publishedAt.toIso8601String(),
        'categoryIds': categoryIds,
        'link': link,
      };

  factory NewsArticle.fromJson(Map<String, dynamic> json) => NewsArticle(
        id: json['id'] as int,
        title: json['title'] as String,
        excerpt: json['excerpt'] as String,
        content: json['content'] as String,
        imageUrl: json['imageUrl'] as String,
        publishedAt: DateTime.parse(json['publishedAt'] as String),
        categoryIds: (json['categoryIds'] as List<dynamic>)
            .map((e) => e as int)
            .toList(),
        link: json['link'] as String,
      );
}
