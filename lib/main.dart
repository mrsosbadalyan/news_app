import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/news_api_service.dart';
import 'data/news_repository.dart';
import 'presentation/bloc/news_bloc.dart';
import 'presentation/screens/news_list_screen.dart';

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
      create: (_) => NewsBloc(repository)..add(NewsStarted()),
      child: MaterialApp(
        title: 'News App',
        theme: ThemeData(
          primaryColor: const Color(0xFF142850),
          useMaterial3: false,
        ),
        home: const NewsListScreen(),
      ),
    );
  }
}
