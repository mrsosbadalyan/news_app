import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../data/models/article.dart';
import '../../data/news_repository.dart';

part 'news_event.dart';
part 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsRepository _repository;

  NewsBloc(this._repository) : super(const NewsState.initial()) {
    on<NewsStarted>(_onStarted);
  }

  Future<void> _onStarted(
      NewsStarted event, Emitter<NewsState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      final articles = await _repository.getTopHeadlines();
      emit(state.copyWith(isLoading: false, articles: articles));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
        articles: [],
      ));
    }
  }
}
