import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';
import 'models/article.dart';

class NewsApiService {
  final http.Client _client;

  NewsApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Article>> fetchTopHeadlines({
    String? category,
    String? query,
  }) async {
    final uri = Uri.parse(baseUrl).replace(queryParameters: {
      'country': defaultCountry,
      if (category != null && category.isNotEmpty) 'category': category,
      if (query != null && query.isNotEmpty) 'q': query,
      'apiKey': newsApiKey,
    });

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load news: ${response.statusCode}');
    }

    final jsonMap = json.decode(response.body) as Map<String, dynamic>;
    final articlesJson = jsonMap['articles'] as List<dynamic>;

    return articlesJson
        .map((e) => Article.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
