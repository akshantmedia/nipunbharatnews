import '../entities/news_post.dart';

abstract class NewsRepositoryContract {
  Future<List<NewsPost>> fetch();
}
