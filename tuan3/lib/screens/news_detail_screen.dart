// lib/screens/news_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/article.dart';

class NewsDetailScreen extends StatelessWidget {
  final Article article;
  const NewsDetailScreen({super.key, required this.article});

  // Hàm mở liên kết bài viết gốc
  Future<void> _launchUrl() async {
    final url = Uri.parse(article.url!);
    // Kiểm tra xem có thể mở URL không
    if (await canLaunchUrl(url)) { 
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      // Thông báo nếu không thể mở
      throw 'Không thể mở liên kết: ${article.url}'; 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi Tiết Bài Viết'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Tiêu đề
            Text(
              article.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // Nguồn và Ngày
            Text(
              'Nguồn: ${article.sourceName ?? 'Không rõ'} | Ngày: ${article.publishedAt?.substring(0, 10) ?? 'Không rõ'}',
              style: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 15),

            // Hình ảnh chi tiết (nếu có)
            if (article.urlToImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  article.urlToImage!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 100, color: Colors.grey),
                ),
              ),
            const SizedBox(height: 15),

            // Mô tả/Nội dung ngắn
            Text(
              article.description ?? article.content ?? 'Bài viết không có mô tả chi tiết.',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Nút mở liên kết gốc
            if (article.url != null)
              Center(
                child: ElevatedButton.icon(
                  onPressed: article.url != null ? _launchUrl : null,
                  icon: const Icon(Icons.open_in_browser),
                  label: const Text('Đọc Toàn Bộ (Mở Trình Duyệt)'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}