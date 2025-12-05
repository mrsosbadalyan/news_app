part of 'news_bloc.dart';

class NewsState extends Equatable {
  final bool isLoading;
  final List<Article> articles;
  final String? errorMessage;
  final String category; // business, entertainment, general, health, or ''
  final String query;

  const NewsState({
    required this.isLoading,
    required this.articles,
    required this.category,
    required this.query,
    this.errorMessage,
  });

  const NewsState.initial()
      : isLoading = false,
        articles = const [],
        category = '',
        query = '',
        errorMessage = null;

  NewsState copyWith({
    bool? isLoading,
    List<Article>? articles,
    String? errorMessage,
    String? category,
    String? query,
  }) {
    return NewsState(
      isLoading: isLoading ?? this.isLoading,
      articles: articles ?? this.articles,
      errorMessage: errorMessage,
      category: category ?? this.category,
      query: query ?? this.query,
    );
  }

  @override
  List<Object?> get props => [isLoading, articles, errorMessage, category, query];
}
