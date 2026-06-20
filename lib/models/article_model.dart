class ArticleModel {
  final int id;
  final String title;
  final String summary;
  final String imageUrl;
  final String newsSite;
  final String url;
  final String publishedAt;

  ArticleModel({
    required this.id,
    required this.title,
    required this.summary,
    required this.imageUrl,
    required this.newsSite,
    required this.url,
    required this.publishedAt,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      summary: json['summary'] ?? '',
      imageUrl: (json['image_url'] ?? '')
          .toString()
          .replaceFirst('http://', 'https://'),
      newsSite: json['news_site'] ?? '',
      url: json['url'] ?? '',
      publishedAt: json['published_at'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'summary': summary,
      'image_url': imageUrl,
      'news_site': newsSite,
      'url': url,
      'published_at': publishedAt,
    };
  }
}
