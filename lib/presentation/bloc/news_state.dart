part of 'news_bloc.dart';

class NewsState extends Equatable {
  final bool isLoading;
  final List<Article> articles;
  final String? errorMessage;

  const NewsState({
    required this.isLoading,
    required this.articles,
    this.errorMessage,
  });

  const NewsState.initial()
      : isLoading = false,
        articles = const [],
        errorMessage = null;

  NewsState copyWith({
    bool? isLoading,
    List<Article>? articles,
    String? errorMessage,
  }) {
    return NewsState(
      isLoading: isLoading ?? this.isLoading,
      articles: articles ?? this.articles,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [isLoading, articles, errorMessage];
}
