import 'package:dio/dio.dart';

import '../core/constants/app_constants.dart';
import '../models/news_article.dart';
import '../models/news_category.dart';

class WordPressApiService {
  final Dio dio;

  WordPressApiService(this.dio);

  Future<List<NewsArticle>> fetchPosts({
    required int page,
    int? categoryId,
    String? search,
  }) async {
    final response = await dio.get(
      '${AppConstants.wpBaseUrl}/posts',
      queryParameters: {
        'page': page,
        'per_page': AppConstants.pageSize,
        '_embed': true,
        if (categoryId != null) 'categories': categoryId,
        if (search != null && search.isNotEmpty) 'search': search,
      },
    );

    return (response.data as List<dynamic>)
        .map((e) => NewsArticle.fromWordPress(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<NewsCategory>> fetchCategories() async {
    final response = await dio.get(
      '${AppConstants.wpBaseUrl}/categories',
      queryParameters: {'per_page': 100},
    );
    return (response.data as List<dynamic>)
        .map((e) => NewsCategory.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
