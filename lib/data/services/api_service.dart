import 'package:dio/dio.dart';

import '../../core/constants/app_constants.dart';
import '../models/news_post_model.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<NewsPost>> fetchPosts({required int page, int perPage = 10}) async {
    final response = await _dio.get(
      AppConstants.wordpressBaseUrl,
      queryParameters: {
        'page': page,
        'per_page': perPage,
        '_embed': true,
      },
    );

    final data = response.data as List<dynamic>;
    return data
        .map((e) => NewsPost.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<NewsPost>> searchPosts(String query) async {
    final response = await _dio.get(
      AppConstants.wordpressBaseUrl,
      queryParameters: {
        'search': query,
        '_embed': true,
      },
    );

    final data = response.data as List<dynamic>;
    return data
        .map((e) => NewsPost.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
