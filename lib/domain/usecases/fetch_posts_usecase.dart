import '../../data/models/news_post_model.dart';
import '../repositories/news_repository.dart';

class FetchPostsUseCase {
  FetchPostsUseCase(this.repository);

  final NewsRepository repository;

  Future<List<NewsPost>> call(int page) => repository.fetchPosts(page);
}
