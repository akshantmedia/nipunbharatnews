import '../entities/news_post.dart';
import '../repositories/news_repository_contract.dart';

class GetNewsUseCase {
  GetNewsUseCase(this._repo);

  final NewsRepositoryContract _repo;

  Future<List<NewsPost>> call() => _repo.fetch();
}
