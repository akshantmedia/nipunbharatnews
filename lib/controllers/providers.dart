import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/news_repository.dart';
import '../services/auth_service.dart';
import '../services/cache_service.dart';
import '../services/wordpress_api_service.dart';
import 'news_controller.dart';

final dioProvider = Provider<Dio>((ref) => Dio());
final cacheServiceProvider = Provider<CacheService>((ref) => CacheService());
final authServiceProvider = Provider<AuthService>((ref) => AuthService());

final newsRepositoryProvider = Provider<NewsRepository>(
  (ref) => NewsRepository(
    api: WordPressApiService(ref.watch(dioProvider)),
    cache: ref.watch(cacheServiceProvider),
  ),
);

final newsControllerProvider =
    StateNotifierProvider<NewsController, NewsState>((ref) {
  return NewsController(ref.watch(newsRepositoryProvider));
});

final bookmarkProvider = StateNotifierProvider<BookmarkController, Set<int>>((ref) {
  return BookmarkController(ref.watch(cacheServiceProvider));
});
