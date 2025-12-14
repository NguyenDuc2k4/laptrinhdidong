import 'package:flutter/material.dart';

class MyClassroom extends StatelessWidget {
  const MyClassroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // nền xám bao ngoài
      body: Center(
        child: Container(
          width: 400, // giống bố cục web đọc báo
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white, // nền trắng bao quanh 5 khối
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildClassCard(
                imagePath: 'assets/images/classroom.jpg',
                subjectName: 'Lập trình Flutter cơ bản và nâng cao',
                subjectCode: 'CS101',
                studentCount: 32,
              ),
              _buildClassCard(
                imagePath: 'assets/images/classroom.jpg',
                subjectName: 'Cấu trúc dữ liệu và giải thuật',
                subjectCode: 'CS201',
                studentCount: 45,
              ),
              _buildClassCard(
                imagePath: 'assets/images/classroom.jpg',
                subjectName: 'Hệ điều hành',
                subjectCode: 'CS301',
                studentCount: 40,
              ),
              _buildClassCard(
                imagePath: 'assets/images/classroom.jpg',
                subjectName: 'Mạng máy tính',
                subjectCode: 'CS401',
                studentCount: 28,
              ),
              _buildClassCard(
                imagePath: 'assets/images/classroom.jpg',
                subjectName: 'Cơ sở dữ liệu',
                subjectCode: 'CS501',
                studentCount: 36,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==============================
  // HÀM TẠO KHỐI MÔN HỌC
  // ==============================
  Widget _buildClassCard({
    required String imagePath,
    required String subjectName,
    required String subjectCode,
    required int studentCount,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      height: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.25),
            BlendMode.darken,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.black.withOpacity(0.3),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== BÊN TRÁI =====
            Expanded(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subjectName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        'Mã: $subjectCode',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '$studentCount học viên',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // ===== BÊN PHẢI =====
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.topRight,
                child: const Icon(
                  Icons.more_horiz,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
