class ArticleSource {
  final String? id;
  final String? name;

  ArticleSource({this.id, this.name});

  factory ArticleSource.fromJson(Map<String, dynamic> json) {
    return ArticleSource(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );
  }
}

class Article {
  final ArticleSource? source;
  final String? author;
  final String? title;
  final String? description;
  final String? urlToImage;
  final String? content;

  Article({
    this.source,
    this.author,
    this.title,
    this.description,
    this.urlToImage,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      source: json['source'] != null
          ? ArticleSource.fromJson(json['source'])
          : null,
      author: json['author'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      urlToImage: json['urlToImage'] as String?,
      content: json['content'] as String?,
    );
  }
}
