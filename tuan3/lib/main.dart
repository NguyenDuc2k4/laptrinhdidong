import 'package:flutter/material.dart';

// ==========================================================
// 1. IMPORT TẤT CẢ CÁC BÀI TẬP (12 files)
// ==========================================================
// Các file nằm ngay trong thư mục 'lib'
import 'bai1.dart'; 
import 'bai2.dart'; 
import 'countdown_timer.dart';
import 'counter_app.dart';
import 'change_color_app.dart';
import 'login.dart';          
import 'register.dart';      
import 'login_screen.dart';  
import 'my_product.dart';
import 'myclassroom.dart'; 
import 'myhomepage.dart';    

// Các file nằm trong thư mục con
// (Lưu ý: news_list_screen.dart phải được gọi bằng đường dẫn tuyệt đối hoặc tương đối)
import 'screens/news_list_screen.dart'; // <<< Đã sửa đường dẫn Import

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kho Bài Tập Flutter',
      debugShowCheckedModeBanner: false,
      
      home: const HomeScreen(), 
      
      // ==========================================================
      // 2. KHAI BÁO NAMED ROUTES
      // ==========================================================
      routes: {
        '/bai1': (context) => const Bai1(), 
        '/bai2': (context) => const Bai2(), 
        '/countdown': (context) => const CountdownTimerApp(), 
        '/counter': (context) => const CounterApp(), 
        '/changecolor': (context) => const ChangeColorApp(), 
        '/login_ui': (context) => const Login(), 
        '/register_ui': (context) => const Register(), 
        '/login_api': (context) => const LoginScreen(), 
        '/myproduct': (context) => const MyProduct(), 
        '/myclassroom': (context) => const MyClassroom(), 
        '/myhomepage': (context) => const MyHomePage(), 
        // Route cho bài tập mới
        '/news_app': (context) => const NewsListScreen(), 
      },
    );
  }
}

// ==========================================================
// 3. MÀN HÌNH CHÍNH (HomeScreen) - Button đa màu
// ==========================================================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Danh sách 12 bài tập
  final List<Map<String, dynamic>> exercises = const [
    // Bài tập mới được đặt lên đầu
    {'title': 'news_list_screen', 'route': '/news_app', 'color': Colors.deepPurpleAccent}, 
    {'title': 'myhomepage', 'route': '/myhomepage', 'color': Colors.indigo},
    {'title': 'bai1', 'route': '/bai1', 'color': Colors.blue},
    {'title': 'bai2', 'route': '/bai2', 'color': Colors.cyan},
    {'title': 'countdown_timer', 'route': '/countdown', 'color': Colors.green},
    {'title': 'counter_app', 'route': '/counter', 'color': Colors.deepOrange},
    {'title': 'change_color_app', 'route': '/changecolor', 'color': Colors.pink},
    {'title': 'login', 'route': '/login_ui', 'color': Colors.purple},
    {'title': 'register', 'route': '/register_ui', 'color': Colors.deepPurple},
    {'title': 'login_screen', 'route': '/login_api', 'color': Colors.red},
    {'title': 'my_product', 'route': '/myproduct', 'color': Colors.teal},
    {'title': 'myclassroom', 'route': '/myclassroom', 'color': Colors.brown},
  ];

  static const Color appBarColor = Color(0xFF1976D2); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kho Bài Tập Flutter (12 Bài)'),
        backgroundColor: appBarColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          final item = exercises[index];
          return _buildExerciseListItem(
            context, 
            item['title'] as String, 
            item['route'] as String,
            item['color'] as Color,
          );
        },
      ),
    );
  }

  Widget _buildExerciseListItem(BuildContext context, String title, String route, Color itemColor) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell( 
        onTap: () {
          Navigator.pushNamed(context, route);
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          decoration: BoxDecoration(
            color: itemColor.withOpacity(0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title.toUpperCase(),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: itemColor, 
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 24,
                  color: itemColor.withOpacity(0.7), 
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}