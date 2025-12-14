// lib/services/api_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class ApiService {
  // Thay thế YOUR_API_KEY bằng API Key của bạn
  static const String API_KEY = '9b9edb9a10f5457284822f7722ff9447'; 
  static const String BASE_URL = 'https://newsapi.org/v2';

  Future<List<Article>> fetchTopHeadlines() async {
    // 💡 ĐÃ THAY ĐỔI: Lấy tin tức nổi bật từ Mỹ (country=us) để đảm bảo có dữ liệu
    final url = Uri.parse('$BASE_URL/top-headlines?country=us&apiKey=$API_KEY'); 

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['status'] == 'ok' && data['articles'] != null) {
          List<dynamic> articlesJson = data['articles'];
          // Chuyển danh sách JSON thành danh sách đối tượng Article
          return articlesJson.map((json) => Article.fromJson(json)).toList(); 
        } else {
          // Xử lý trường hợp API trả về lỗi hoặc không có bài viết
          throw Exception('API status not ok or articles are null: ${data['message']}');
        }
      } else {
        // Xử lý lỗi HTTP (ví dụ: 404, 500)
        throw Exception('Failed to load news: HTTP ${response.statusCode}');
      }
    } catch (e) {
      // Xử lý các lỗi khác (ví dụ: mất mạng, lỗi phân tích JSON)
      print('Error fetching news: $e');
      // Trả về danh sách rỗng nếu có lỗi
      return []; 
    }
  }
}