class NewsPost {
  final int id;
  final String title;
  final String excerpt;
  final String content;
  final String imageUrl;
  final DateTime date;
  final List<int> categories;
  final String link;

  NewsPost({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.content,
    required this.imageUrl,
    required this.date,
    required this.categories,
    required this.link,
  });

  factory NewsPost.fromJson(Map<String, dynamic> json) {
    final embedded = json['_embedded'] as Map<String, dynamic>?;
    final media = embedded?['wp:featuredmedia'] as List<dynamic>?;
    final sourceUrl = media?.isNotEmpty == true
        ? (media!.first['source_url'] as String?) ?? ''
        : '';

    return NewsPost(
      id: json['id'] ?? 0,
      title: json['title']?['rendered'] ?? '',
      excerpt: json['excerpt']?['rendered'] ?? '',
      content: json['content']?['rendered'] ?? '',
      imageUrl: sourceUrl,
      date: DateTime.tryParse(json['date'] ?? '') ?? DateTime.now(),
      categories: (json['categories'] as List<dynamic>? ?? [])
          .map((e) => e as int)
          .toList(),
      link: json['link'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'excerpt': excerpt,
      'content': content,
      'imageUrl': imageUrl,
      'date': date.toIso8601String(),
      'categories': categories.join(','),
      'link': link,
    };
  }

  factory NewsPost.fromMap(Map<String, dynamic> map) {
    return NewsPost(
      id: map['id'] as int,
      title: map['title'] as String,
      excerpt: map['excerpt'] as String,
      content: map['content'] as String,
      imageUrl: map['imageUrl'] as String,
      date: DateTime.parse(map['date'] as String),
      categories: (map['categories'] as String)
          .split(',')
          .where((e) => e.isNotEmpty)
          .map(int.parse)
          .toList(),
      link: map['link'] as String,
    );
  }
}
