import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../data/models/article.dart';
import '../../data/news_repository.dart';

part 'news_event.dart';
part 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsRepository _repository;
  final Connectivity _connectivity;

  // cache for offline search
  List<Article> _cache = [];

  NewsBloc(this._repository, this._connectivity)
      : super(const NewsState.initial()) {
    on<NewsStarted>(_onStarted);
    on<NewsRefreshRequested>(_onRefreshRequested);
    on<NewsCategoryChanged>(_onCategoryChanged);
    on<NewsSearchSubmitted>(_onSearchSubmitted);
    on<NewsSearchCleared>(_onSearchCleared);
    on<NewsResetRequested>(_onResetRequested); // NEW
  }

  Future<void> _load({
    required Emitter<NewsState> emit,
    String? category,
    String? query,
  }) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      final articles =
      await _repository.getTopHeadlines(category: category, query: query);
      _cache = articles;
      emit(state.copyWith(
        isLoading: false,
        articles: articles,
        query: query ?? '',
        category: category ?? state.category,
      ));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, errorMessage: e.toString(), articles: []));
    }
  }

  Future<void> _onStarted(
      NewsStarted event, Emitter<NewsState> emit) async {
    await _load(emit: emit, category: state.category);
  }

  Future<void> _onRefreshRequested(
      NewsRefreshRequested event, Emitter<NewsState> emit) async {
    await _load(emit: emit, category: state.category, query: state.query);
  }

  Future<void> _onCategoryChanged(
      NewsCategoryChanged event, Emitter<NewsState> emit) async {
    emit(state.copyWith(category: event.category));
    await _load(emit: emit, category: event.category);
  }

  Future<void> _onSearchSubmitted(
      NewsSearchSubmitted event, Emitter<NewsState> emit) async {
    final query = event.query.trim();
    if (query.isEmpty) {
      // empty search -> reset to initial list
      await _load(emit: emit, category: '', query: '');
      return;
    }

    final connectivityResult = await _connectivity.checkConnectivity();
    final hasConnection = connectivityResult != ConnectivityResult.none;

    // offline → local search in cache
    if (!hasConnection && _cache.isNotEmpty) {
      final filtered = _cache
          .where((a) =>
      (a.title ?? '').toLowerCase().contains(query.toLowerCase()) ||
          (a.description ?? '')
              .toLowerCase()
              .contains(query.toLowerCase()))
          .toList();
      emit(state.copyWith(query: query, articles: filtered));
      return;
    }

    // online → API search
    await _load(
      emit: emit,
      category: state.category,
      query: query,
    );
  }

  // added by me: clearing search now reloads initial list (no filters, no query)
  Future<void> _onSearchCleared(
      NewsSearchCleared event, Emitter<NewsState> emit) async {
    await _load(emit: emit, category: '', query: '');
  }

  // added by me tapping "News" in header does the same reset
  Future<void> _onResetRequested(
      NewsResetRequested event, Emitter<NewsState> emit) async {
    await _load(emit: emit, category: '', query: '');
  }
}
