class Article {
  final int id;
  final String title;
  final String body;
  final List<dynamic> tags;

  Article({
    required this.id,
    required this.title,
    required this.body,
    required this.tags,
  });

  /// Ảnh giả theo id (ổn định, đẹp)
  String get imageUrl =>
      'https://picsum.photos/seed/$id/400/200';

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'],
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      tags: json['tags'] ?? [],
    );
  }
}
