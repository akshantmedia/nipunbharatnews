import '../../data/models/news_post_model.dart';

abstract class NewsRepository {
  Future<List<NewsPost>> fetchPosts(int page);
  Future<List<NewsPost>> searchPosts(String query);
  Future<void> cacheOffline(List<NewsPost> posts);
  Future<List<NewsPost>> getOfflinePosts();
  Future<List<int>> getBookmarks();
  Future<void> saveBookmarks(List<int> ids);
}
