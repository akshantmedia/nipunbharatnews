import 'package:dio/dio.dart';

import '../../core/constants/app_constants.dart';
import '../models/news_post_model.dart';

class NewsApiService {
  NewsApiService() : _dio = Dio(BaseOptions(baseUrl: AppConstants.wordpressBaseUrl));

  final Dio _dio;

  Future<List<NewsPostModel>> fetchPosts({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? search,
  }) async {
    final Map<String, dynamic> params = <String, dynamic>{
      'page': page,
      'per_page': perPage,
      '_embed': true,
      if (categoryId != null) 'categories': categoryId,
      if (search != null && search.isNotEmpty) 'search': search,
    };

    final Response<dynamic> response = await _dio.get<dynamic>(AppConstants.postsEndpoint, queryParameters: params);
    final List<dynamic> data = response.data as List<dynamic>;
    return data
        .map((dynamic e) => NewsPostModel.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);
  }
}
