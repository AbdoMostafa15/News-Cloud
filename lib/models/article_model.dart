class ArticleModel {
  final String title;
  final String subTitle;
  final String image;
  final String url;
  final String? source;
  final String? date;
  final String? content;

  ArticleModel({
    required this.title,
    required this.subTitle,
    required this.image,
    required this.url,
    this.source,
    this.date,
    this.content,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? '',
      subTitle: json['description'] ?? '',
      image: json['urlToImage'] ?? '',
      url: json['url'] ?? '',
      source: json['source']?['name'],
      date: json['publishedAt'],
      content: json['content'],
    );
  }
}
