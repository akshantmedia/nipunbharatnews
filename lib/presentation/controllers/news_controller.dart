import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/local/bookmark_local_service.dart';
import '../../data/models/news_post_model.dart';
import '../../data/repositories/news_repository.dart';
import '../../data/services/news_api_service.dart';

final Provider<NewsRepository> newsRepositoryProvider = Provider<NewsRepository>(
  (Ref ref) => NewsRepository(NewsApiService(), BookmarkLocalService()),
);

final FutureProvider<void> bookmarkBootstrapProvider = FutureProvider<void>((Ref ref) async {
  await ref.read(newsRepositoryProvider).bookmarks();
});

class NewsState {
  const NewsState({
    this.items = const <NewsPostModel>[],
    this.trending = const <NewsPostModel>[],
    this.page = 1,
    this.hasMore = true,
    this.loading = false,
    this.category,
    this.search,
  });

  final List<NewsPostModel> items;
  final List<NewsPostModel> trending;
  final int page;
  final bool hasMore;
  final bool loading;
  final String? category;
  final String? search;

  NewsState copyWith({
    List<NewsPostModel>? items,
    List<NewsPostModel>? trending,
    int? page,
    bool? hasMore,
    bool? loading,
    String? category,
    String? search,
    bool resetCategory = false,
    bool resetSearch = false,
  }) {
    return NewsState(
      items: items ?? this.items,
      trending: trending ?? this.trending,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      loading: loading ?? this.loading,
      category: resetCategory ? null : (category ?? this.category),
      search: resetSearch ? null : (search ?? this.search),
    );
  }
}

final StateNotifierProvider<NewsController, NewsState> newsControllerProvider =
    StateNotifierProvider<NewsController, NewsState>(NewsController.new);

class NewsController extends StateNotifier<NewsState> {
  NewsController(this._ref) : super(const NewsState()) {
    refresh();
  }

  final Ref _ref;

  Future<void> refresh({String? category, String? search}) async {
    state = state.copyWith(
      items: <NewsPostModel>[],
      page: 1,
      hasMore: true,
      loading: true,
      category: category,
      search: search,
      resetCategory: category == null,
      resetSearch: search == null,
    );

    final List<NewsPostModel> posts = await _ref.read(newsRepositoryProvider).getPosts(
          page: 1,
          categoryId: _mapCategory(category),
          search: search,
        );

    final List<NewsPostModel> trending = await _ref.read(newsRepositoryProvider).trending();

    state = state.copyWith(
      items: posts,
      trending: trending,
      page: 2,
      hasMore: posts.isNotEmpty,
      loading: false,
    );
  }

  Future<void> fetchMore() async {
    if (!state.hasMore || state.loading) return;
    state = state.copyWith(loading: true);

    final List<NewsPostModel> posts = await _ref.read(newsRepositoryProvider).getPosts(
          page: state.page,
          categoryId: _mapCategory(state.category),
          search: state.search,
        );

    state = state.copyWith(
      items: <NewsPostModel>[...state.items, ...posts],
      page: state.page + 1,
      hasMore: posts.isNotEmpty,
      loading: false,
    );
  }

  int? _mapCategory(String? category) {
    // TODO: replace with actual WordPress category IDs.
    const Map<String, int> ids = <String, int>{
      'Politics': 2,
      'State': 3,
      'Crime': 4,
      'Education': 5,
      'Business': 6,
      'Sports': 7,
      'Technology': 8,
      'Entertainment': 9,
    };
    return ids[category ?? ''];
  }
}
