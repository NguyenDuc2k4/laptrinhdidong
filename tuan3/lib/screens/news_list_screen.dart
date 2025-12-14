// lib/screens/news_list_screen.dart

import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/api_service.dart';
import 'news_detail_screen.dart'; 
// Import thư viện giúp định dạng ngày tháng dễ đọc hơn (cần thêm vào pubspec.yaml nếu chưa có)
// import 'package:intl/intl.dart'; 

class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  late Future<List<Article>> _futureArticles;

  @override
  void initState() {
    super.initState();
    // Tải dữ liệu khi màn hình được tạo
    _futureArticles = ApiService().fetchTopHeadlines(); 
  }

  // Hàm định dạng ngày tháng cho dễ đọc (ví dụ: 2025-12-01 -> 01/12/2025)
  // Nếu bạn chưa thêm thư viện 'intl', hãy xóa phần này hoặc thêm nó vào pubspec.yaml
  // String _formatDate(String? dateString) {
  //   if (dateString == null) return 'Không rõ ngày';
  //   try {
  //     final dateTime = DateTime.parse(dateString);
  //     return DateFormat('dd/MM/yyyy').format(dateTime);
  //   } catch (e) {
  //     return 'Ngày không hợp lệ';
  //   }
  // }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📰 Tin Tức Quốc Tế', style: TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 1,
      ),
      body: FutureBuilder<List<Article>>(
        future: _futureArticles, 
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) { 
            return const Center(child: CircularProgressIndicator());
          } 
          else if (snapshot.hasError) { 
            return Center(child: Text('Lỗi tải tin tức: ${snapshot.error}', style: TextStyle(color: Colors.red)));
          } 
          else if (snapshot.hasData) { 
            final articles = snapshot.data!;
            if (articles.isEmpty) {
              return const Center(child: Text('Không tìm thấy bài viết nào. Hãy kiểm tra API Key.', style: TextStyle(color: Colors.grey)));
            }
            return ListView.builder(
              padding: const EdgeInsets.only(top: 8.0),
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final article = articles[index];
                return _buildArticleCard(context, article);
              },
            );
          }
          return const Center(child: Text('Đang tải...'));
        },
      ),
    );
  }

  // Widget riêng để hiển thị từng mục trong danh sách dưới dạng Card
  Widget _buildArticleCard(BuildContext context, Article article) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () { 
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NewsDetailScreen(article: article),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Hình thu nhỏ được làm đẹp hơn
              _buildThumbnail(article.urlToImage), 
              const SizedBox(width: 12),
              
              // Tiêu đề, Mô tả và Thông tin nguồn
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      article.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, 
                          fontSize: 17,
                          color: Colors.black87
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),

                    // Thông tin Nguồn và Ngày đăng
                    Text(
                      '${article.sourceName ?? 'Không rõ nguồn'} | ${article.publishedAt?.substring(0, 10) ?? 'Không rõ ngày'}',
                      style: TextStyle(
                          color: Colors.blueGrey.shade600, 
                          fontSize: 12,
                          fontStyle: FontStyle.italic
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),

                    // Mô tả ngắn
                    Text(
                      article.description ?? 'Bài viết này không có mô tả ngắn.',
                      style: const TextStyle(
                          color: Colors.grey, 
                          fontSize: 14
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget hiển thị hình ảnh với kích thước và bo góc đẹp hơn
  Widget _buildThumbnail(String? imageUrl) {
    const double imageSize = 110;

    if (imageUrl != null && imageUrl.isNotEmpty) { 
      return Container(
        width: imageSize,
        height: imageSize,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          // Thêm border nhẹ
          border: Border.all(color: Colors.grey.shade300, width: 1), 
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7.0),
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              // Hiển thị vòng tròn tải khi ảnh đang load
              return Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                      : null,
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) => _buildPlaceholder(imageSize),
          ),
        ),
      );
    } 
    else {
      return _buildPlaceholder(imageSize);
    }
  }

  // Widget thay thế khi không có ảnh
  Widget _buildPlaceholder(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: const Center(
        child: Icon(Icons.photo_library_outlined, color: Colors.grey, size: 40),
      )
    );
  }
}