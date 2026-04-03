import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/news_article.dart';
import '../models/news_category.dart';
import '../repositories/news_repository.dart';
import '../services/cache_service.dart';

class NewsState {
  final bool loading;
  final bool hasMore;
  final int page;
  final List<NewsArticle> news;
  final List<NewsCategory> categories;
  final int? selectedCategoryId;
  final String searchQuery;

  NewsState({
    this.loading = false,
    this.hasMore = true,
    this.page = 1,
    this.news = const [],
    this.categories = const [],
    this.selectedCategoryId,
    this.searchQuery = '',
  });

  NewsState copyWith({
    bool? loading,
    bool? hasMore,
    int? page,
    List<NewsArticle>? news,
    List<NewsCategory>? categories,
    int? selectedCategoryId,
    bool clearCategory = false,
    String? searchQuery,
  }) {
    return NewsState(
      loading: loading ?? this.loading,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
      news: news ?? this.news,
      categories: categories ?? this.categories,
      selectedCategoryId:
          clearCategory ? null : (selectedCategoryId ?? this.selectedCategoryId),
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class NewsController extends StateNotifier<NewsState> {
  final NewsRepository _repository;

  NewsController(this._repository) : super(NewsState()) {
    initialize();
  }

  Future<void> initialize() async {
    await Future.wait([fetchCategories(), refresh()]);
  }

  Future<void> fetchCategories() async {
    final categories = await _repository.fetchCategories();
    state = state.copyWith(categories: categories);
  }

  Future<void> refresh() async {
    state = state.copyWith(page: 1, hasMore: true, loading: true);
    final posts = await _repository.fetchNews(
      page: 1,
      categoryId: state.selectedCategoryId,
      search: state.searchQuery,
    );
    state = state.copyWith(loading: false, news: posts, hasMore: posts.isNotEmpty);
  }

  Future<void> loadMore() async {
    if (state.loading || !state.hasMore) return;
    state = state.copyWith(loading: true);
    final nextPage = state.page + 1;
    final more = await _repository.fetchNews(
      page: nextPage,
      categoryId: state.selectedCategoryId,
      search: state.searchQuery,
    );
    state = state.copyWith(
      loading: false,
      page: nextPage,
      news: [...state.news, ...more],
      hasMore: more.isNotEmpty,
    );
  }

  Future<void> setCategory(int? categoryId) async {
    state = state.copyWith(selectedCategoryId: categoryId, page: 1, hasMore: true);
    await refresh();
  }

  Future<void> setSearch(String query) async {
    state = state.copyWith(searchQuery: query, page: 1, hasMore: true);
    await refresh();
  }

  List<NewsArticle> trendingNews() {
    final copy = [...state.news];
    copy.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
    return copy.take(5).toList();
  }
}

class BookmarkController extends StateNotifier<Set<int>> {
  final CacheService _cacheService;

  BookmarkController(this._cacheService) : super({}) {
    load();
  }

  Future<void> load() async {
    state = await _cacheService.getBookmarks();
  }

  Future<void> toggle(int articleId) async {
    await _cacheService.toggleBookmark(articleId);
    state = await _cacheService.getBookmarks();
  }
}
