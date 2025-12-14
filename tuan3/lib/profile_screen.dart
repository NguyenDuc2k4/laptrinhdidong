import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final Map<String, dynamic> userData;

  const ProfileScreen({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thông tin User")),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          // 1. Chữ PROFILE to (như yêu cầu)
          const Center(
            child: Text(
              "PROFILE",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),

          // 2. Ảnh đại diện (Vẫn giữ để cho đẹp giao diện)
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(userData['image'] ?? ""),
              onBackgroundImageError: (_, __) {}, 
              child: (userData['image'] == null) ? const Icon(Icons.person, size: 60) : null,
            ),
          ),
          const SizedBox(height: 30),

          // 3. Các thông tin cụ thể bạn yêu cầu
          _buildRow("ID", userData['id']),
          _buildRow("First Name", userData['firstName']),
          _buildRow("Last Name", userData['lastName']),
          _buildRow("Maiden Name", userData['maidenName']),
          _buildRow("Age", userData['age']),
          _buildRow("Gender", userData['gender']),
          _buildRow("Email", userData['email']),
          _buildRow("Phone", userData['phone']),
          _buildRow("Birth Date", userData['birthDate']),

        ],
      ),
    );
  }

  // Hàm tạo dòng thông tin (Label bên trái, Giá trị bên phải)
  Widget _buildRow(String label, dynamic value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15), // Khoảng cách giữa các dòng
      padding: const EdgeInsets.only(bottom: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)), // Kẻ gạch ngang mờ
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cột tên trường
          SizedBox(
            width: 110, 
            child: Text(
              label, 
              style: const TextStyle(
                fontWeight: FontWeight.bold, 
                fontSize: 16,
                color: Colors.blueGrey
              ),
            ),
          ),
          // Cột giá trị
          Expanded(
            child: Text(
              value?.toString() ?? "", // Chuyển đổi an toàn sang chữ
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}