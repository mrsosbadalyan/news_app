part of 'news_bloc.dart';

abstract class NewsEvent extends Equatable {
  const NewsEvent();

  @override
  List<Object?> get props => [];
}

class NewsStarted extends NewsEvent {}

class NewsRefreshRequested extends NewsEvent {}

class NewsCategoryChanged extends NewsEvent {
  final String category; // "business", "entertainment", etc.

  const NewsCategoryChanged(this.category);

  @override
  List<Object?> get props => [category];
}

class NewsSearchSubmitted extends NewsEvent {
  final String query;

  const NewsSearchSubmitted(this.query);

  @override
  List<Object?> get props => [query];
}

class NewsSearchCleared extends NewsEvent {}

// from me added when user taps "News" in header – reset to initial state
class NewsResetRequested extends NewsEvent {}
