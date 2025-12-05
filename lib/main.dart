import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'core/constants.dart';
import 'data/news_api_service.dart';
import 'data/news_repository.dart';
import 'presentation/bloc/news_bloc.dart';
import 'presentation/screens/news_list_screen.dart';
import 'presentation/screens/news_detail_screen.dart';
import 'data/models/article.dart';

void main() {
  final apiService = NewsApiService();
  final repository = NewsRepository(apiService);
  runApp(NewsApp(repository: repository));
}

class NewsApp extends StatelessWidget {
  final NewsRepository repository;

  const NewsApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
      NewsBloc(repository, Connectivity())..add(NewsStarted()),
      child: MaterialApp(
        title: 'News App',
        theme: ThemeData(
          primaryColor: const Color(0xFF142850),
          useMaterial3: false,
        ),
        onGenerateRoute: (settings) {
          if (settings.name == NewsDetailScreen.routeName) {
            final article = settings.arguments as Article;
            return MaterialPageRoute(
              builder: (_) => NewsDetailScreen(article: article),
            );
          }
          return MaterialPageRoute(
            builder: (_) => const NewsListScreen(),
          );
        },
      ),
    );
  }
}
