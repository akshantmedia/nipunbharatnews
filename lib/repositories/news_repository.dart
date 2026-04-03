import '../models/news_article.dart';
import '../models/news_category.dart';
import '../services/cache_service.dart';
import '../services/wordpress_api_service.dart';

class NewsRepository {
  final WordPressApiService api;
  final CacheService cache;

  NewsRepository({required this.api, required this.cache});

  Future<List<NewsArticle>> fetchNews({
    required int page,
    int? categoryId,
    String? search,
  }) async {
    try {
      final posts = await api.fetchPosts(
        page: page,
        categoryId: categoryId,
        search: search,
      );
      if (page == 1) {
        await cache.cacheNews(posts);
      }
      return posts;
    } catch (_) {
      if (page == 1) {
        return cache.getCachedNews();
      }
      rethrow;
    }
  }

  Future<List<NewsCategory>> fetchCategories() => api.fetchCategories();
}
