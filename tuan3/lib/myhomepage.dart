import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color.fromARGB(255, 255, 255, 255), // nền trắng nhạt phủ toàn màn hình
        child: Center(
          child: Container(
            width: 450, // giống web đọc báo, giới hạn chiều ngang
            color: const Color.fromARGB(255, 233, 230, 230), // khối nội dung màu xám
            child: Column(
              children: [
                // ====== PHẦN 1: IMAGE (2/6) ======
                Expanded(
                  flex: 2,
                  child: Image.asset(
                    'assets/images/codohue.jpg',
                    fit: BoxFit.cover,
                  ),
                ),

                // ====== PHẦN 2: ĐỊA DANH + STAR (1/6) ======
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        // Địa danh (2/3)
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                'Thừa Thiên Huế, Việt Nam',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              Text('Thành phố mộng mơ'),
                            ],
                          ),
                        ),
                        // Star + số (1/3)
                        Expanded(
                          flex: 1,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: const [
                              Icon(Icons.star, color: Colors.red),
                              SizedBox(width: 4),
                              Text('41'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ====== PHẦN 3: CALL - ROUTE - SHARE (1/6) ======
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton(Icons.call, 'CALL'),
                      _buildButton(Icons.near_me, 'ROUTE'),
                      _buildButton(Icons.share, 'SHARE'),
                    ],
                  ),
                ),

                // ====== PHẦN 4: VĂN BẢN (2/6) ======
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: const Text(
                      'Thừa Thiên Huế là thành phố du lịch nổi tiếng với nhiều danh lam thắng cảnh. '
                      'Nơi đây thu hút hàng triệu lượt khách '
                      'tham quan mỗi năm.',
                      textAlign: TextAlign.justify,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Hàm phụ để tạo button icon + text xanh
  static Widget _buildButton(IconData icon, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.blue),
        SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }
}
