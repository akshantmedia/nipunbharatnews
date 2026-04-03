import 'package:connectivity_plus/connectivity_plus.dart';

import '../local/bookmark_local_service.dart';
import '../models/news_post_model.dart';
import '../services/news_api_service.dart';

class NewsRepository {
  NewsRepository(this._api, this._bookmarkService);

  final NewsApiService _api;
  final BookmarkLocalService _bookmarkService;

  Future<List<NewsPostModel>> getPosts({
    int page = 1,
    int? categoryId,
    String? search,
  }) async {
    final List<ConnectivityResult> connectivity = await Connectivity().checkConnectivity();
    final bool offline = connectivity.contains(ConnectivityResult.none);

    if (offline) {
      // Offline mode returns bookmarked news for reading.
      return _bookmarkService.getBookmarks();
    }

    return _api.fetchPosts(page: page, categoryId: categoryId, search: search);
  }

  Future<List<NewsPostModel>> trending() async {
    final List<NewsPostModel> latest = await _api.fetchPosts(page: 1, perPage: 20);
    latest.sort((NewsPostModel a, NewsPostModel b) => b.id.compareTo(a.id));
    return latest.take(5).toList(growable: false);
  }

  Future<void> toggleBookmark(NewsPostModel post) => _bookmarkService.toggleBookmark(post);

  Future<List<NewsPostModel>> bookmarks() => _bookmarkService.getBookmarks();

  Future<bool> isBookmarked(int id) => _bookmarkService.isBookmarked(id);
}
