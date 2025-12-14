import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'profile_screen.dart'; 

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _userController = TextEditingController(text: "emilys");
  final TextEditingController _passController = TextEditingController(text: "emilyspass");

  Future<void> login() async {
    // BƯỚC 1: ĐĂNG NHẬP ĐỂ LẤY TOKEN
    final urlLogin = Uri.parse('https://dummyjson.com/auth/login');
    
    try {
      final responseLogin = await http.post(
        urlLogin,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "username": _userController.text,
          "password": _passController.text,
          "expiresInMins": 30, // Token sống 30 phút
        }),
      );

      if (responseLogin.statusCode == 200) {
        // Lấy được Token từ kết quả đăng nhập
        final loginData = jsonDecode(responseLogin.body);
        final String token = loginData['accessToken']; // Hoặc 'token' tùy server trả về

        print("Login thành công! Đang lấy full profile...");

        // BƯỚC 2: DÙNG TOKEN ĐỂ GỌI API LẤY FULL THÔNG TIN (/auth/me)
        // Đây chính là bước bạn làm bên Postman lúc nãy
        final urlMe = Uri.parse('https://dummyjson.com/auth/me');
        
        final responseMe = await http.get(
          urlMe,
          headers: {
            'Authorization': 'Bearer $token', // Gắn token vào header y hệt Postman
          },
        );

        if (responseMe.statusCode == 200) {
           // Giải mã dữ liệu ĐẦY ĐỦ (có age, birthDate...)
           final fullUserData = jsonDecode(responseMe.body);
           
           // Gắn lại token vào data (vì api /me đôi khi không trả lại token)
           fullUserData['accessToken'] = token; 

           if (!mounted) return;
           
           // Chuyển sang trang Profile với dữ liệu đầy đủ
           Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProfileScreen(userData: fullUserData),
            ),
          );
        } else {
          print("Lỗi lấy thông tin: ${responseMe.body}");
        }

      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sai tài khoản hoặc mật khẩu!')),
        );
      }
    } catch (e) {
      print("Lỗi kết nối: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "LOGIN",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: _userController,
              decoration: const InputDecoration(labelText: "Username", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _passController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: login,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                child: const Text("LOGIN", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}