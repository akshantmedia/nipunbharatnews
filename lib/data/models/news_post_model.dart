import 'package:html/parser.dart' as html_parser;

/// WordPress post model.
class NewsPostModel {
  NewsPostModel({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.content,
    required this.date,
    required this.imageUrl,
    required this.link,
    required this.categoryIds,
  });

  final int id;
  final String title;
  final String excerpt;
  final String content;
  final String date;
  final String imageUrl;
  final String link;
  final List<int> categoryIds;

  factory NewsPostModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> titleMap = json['title'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final Map<String, dynamic> excerptMap = json['excerpt'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final Map<String, dynamic> contentMap = json['content'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final Map<String, dynamic> embedded = json['_embedded'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final List<dynamic> media = embedded['wp:featuredmedia'] as List<dynamic>? ?? <dynamic>[];

    return NewsPostModel(
      id: json['id'] as int? ?? 0,
      title: _stripHtml(titleMap['rendered']?.toString() ?? ''),
      excerpt: _stripHtml(excerptMap['rendered']?.toString() ?? ''),
      content: contentMap['rendered']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      imageUrl: media.isNotEmpty
          ? ((media.first as Map<String, dynamic>)['source_url']?.toString() ?? '')
          : '',
      link: json['link']?.toString() ?? '',
      categoryIds:
          (json['categories'] as List<dynamic>? ?? <dynamic>[]).map((dynamic e) => e as int).toList(),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'excerpt': excerpt,
        'content': content,
        'date': date,
        'imageUrl': imageUrl,
        'link': link,
        'categoryIds': categoryIds,
      };

  static NewsPostModel fromCache(Map<dynamic, dynamic> json) {
    return NewsPostModel(
      id: json['id'] as int,
      title: json['title'].toString(),
      excerpt: json['excerpt'].toString(),
      content: json['content'].toString(),
      date: json['date'].toString(),
      imageUrl: json['imageUrl'].toString(),
      link: json['link'].toString(),
      categoryIds: (json['categoryIds'] as List<dynamic>).map((dynamic e) => e as int).toList(),
    );
  }

  static String _stripHtml(String htmlText) {
    return html_parser.parse(htmlText).body?.text.trim() ?? htmlText;
  }
}
