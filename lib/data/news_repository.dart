import 'models/article.dart';
import 'news_api_service.dart';

class NewsRepository {
  final NewsApiService _api;

  NewsRepository(this._api);

  Future<List<Article>> getTopHeadlines() {
    return _api.fetchTopHeadlines();
  }
}
