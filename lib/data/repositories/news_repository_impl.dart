import '../../domain/repositories/news_repository.dart';
import '../local/local_storage_service.dart';
import '../models/news_post_model.dart';
import '../services/api_service.dart';

class NewsRepositoryImpl implements NewsRepository {
  NewsRepositoryImpl(this._apiService, this._localStorageService);

  final ApiService _apiService;
  final LocalStorageService _localStorageService;

  @override
  Future<List<NewsPost>> fetchPosts(int page) => _apiService.fetchPosts(page: page);

  @override
  Future<List<NewsPost>> searchPosts(String query) => _apiService.searchPosts(query);

  @override
  Future<void> cacheOffline(List<NewsPost> posts) =>
      _localStorageService.cacheOfflinePosts(posts);

  @override
  Future<List<NewsPost>> getOfflinePosts() => _localStorageService.readOfflinePosts();

  @override
  Future<List<int>> getBookmarks() => _localStorageService.readBookmarks();

  @override
  Future<void> saveBookmarks(List<int> ids) => _localStorageService.saveBookmarks(ids);
}
