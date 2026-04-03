import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../data/local/local_storage_service.dart';
import '../../data/models/news_post_model.dart';
import '../../data/repositories/news_repository_impl.dart';
import '../../data/services/api_service.dart';
import '../../domain/usecases/fetch_posts_usecase.dart';

class NewsController extends ChangeNotifier {
  final NewsRepositoryImpl _repository =
      NewsRepositoryImpl(ApiService(), LocalStorageService());

  late final FetchPostsUseCase _fetchPostsUseCase = FetchPostsUseCase(_repository);

  final List<NewsPost> _posts = [];
  final Set<int> _bookmarks = {};
  List<NewsPost> _trending = [];
  String _selectedCategory = AppConstants.categories.first;
  bool loading = false;
  bool hasMore = true;
  int page = 1;

  List<NewsPost> get posts {
    if (_selectedCategory == 'All') return _posts;
    // Category API mapping is project-specific; here we use a lightweight fallback filter.
    return _posts
        .where((post) =>
            post.title.toLowerCase().contains(_selectedCategory.toLowerCase()))
        .toList();
  }

  List<NewsPost> get trending => _trending;
  String get selectedCategory => _selectedCategory;
  Set<int> get bookmarks => _bookmarks;

  Future<void> bootstrap() async {
    final ids = await _repository.getBookmarks();
    _bookmarks.addAll(ids);
    await fetchNextPage();
  }

  Future<void> fetchNextPage() async {
    if (loading || !hasMore) return;
    loading = true;
    notifyListeners();
    try {
      final result = await _fetchPostsUseCase(page);
      if (result.isEmpty) {
        hasMore = false;
      } else {
        _posts.addAll(result);
        page++;
        await _repository.cacheOffline(_posts.take(20).toList());
        _computeTrending();
      }
    } catch (_) {
      if (_posts.isEmpty) {
        final offline = await _repository.getOfflinePosts();
        _posts.addAll(offline);
      }
    }
    loading = false;
    notifyListeners();
  }

  Future<void> refresh() async {
    page = 1;
    hasMore = true;
    _posts.clear();
    await fetchNextPage();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Future<List<NewsPost>> search(String query) => _repository.searchPosts(query);

  Future<void> toggleBookmark(int postId) async {
    if (_bookmarks.contains(postId)) {
      _bookmarks.remove(postId);
    } else {
      _bookmarks.add(postId);
    }
    await _repository.saveBookmarks(_bookmarks.toList());
    notifyListeners();
  }

  void _computeTrending() {
    final copy = [..._posts];
    copy.sort((a, b) => b.date.compareTo(a.date));
    _trending = copy.take(min(5, copy.length)).toList();
  }
}
