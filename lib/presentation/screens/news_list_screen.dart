import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/news_bloc.dart';
import '../widgets/article_card.dart';
import '../widgets/filter_bottom_sheet.dart';
import 'news_detail_screen.dart';

class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  final _searchController = TextEditingController();

  void _openFilters(BuildContext context, String selectedCategory) {
    showModalBottomSheet(
      context: context,
      builder: (_) => FilterBottomSheet(
        selected: selectedCategory,
        onApply: (category) {
          context.read<NewsBloc>().add(NewsCategoryChanged(category));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF142850),
        // CHANGED: title is tappable – resets to initial page
        title: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            _searchController.clear();
            context.read<NewsBloc>().add(NewsResetRequested());
          },
          child: const Text('News'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              final category = context.read<NewsBloc>().state.category;
              _openFilters(context, category);
            },
          )
        ],
      ),
      body: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) {
          return Column(
            children: [
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          hintText: 'Search',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _searchController.clear();
                        // CHANGED: go back to initial page when text is cleared
                        context.read<NewsBloc>().add(NewsSearchCleared());
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.tune),
                      onPressed: () {
                        _openFilters(context, state.category);
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    context
                        .read<NewsBloc>()
                        .add(NewsRefreshRequested());
                  },
                  child: _buildContent(state),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF142850),
        onPressed: () {
          FocusScope.of(context).unfocus();
          context
              .read<NewsBloc>()
              .add(NewsSearchSubmitted(_searchController.text));
        },
        child: const Icon(Icons.search),
      ),
    );
  }

  Widget _buildContent(NewsState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null) {
      return Center(child: Text(state.errorMessage!));
    }

    if (state.articles.isEmpty) {
      return const Center(child: Text('No Results Found'));
    }

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: state.articles.length,
      itemBuilder: (context, index) {
        final article = state.articles[index];
        return ArticleCard(
          article: article,
          onTap: () {
            Navigator.pushNamed(
              context,
              NewsDetailScreen.routeName,
              arguments: article,
            );
          },
        );
      },
    );
  }
}
