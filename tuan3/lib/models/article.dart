// lib/models/article.dart

class Article {
  final String? sourceName;
  final String title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;

  Article({
    this.sourceName,
    required this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      // Lấy tên nguồn (source name)
      sourceName: json['source'] != null ? json['source']['name'] : 'Nguồn không rõ',
      title: json['title'] ?? 'Không có tiêu đề', // Sử dụng toán tử ?? để cung cấp giá trị mặc định
      description: json['description'],
      url: json['url'],
      urlToImage: json['urlToImage'],
      publishedAt: json['publishedAt'],
      content: json['content'],
    );
  }
}