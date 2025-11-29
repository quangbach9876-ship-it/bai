import 'package:flutter/material.dart';

class AsyncLoadingScreen extends StatefulWidget {
  const AsyncLoadingScreen({super.key});

  @override
  State<AsyncLoadingScreen> createState() => _AsyncLoadingScreenState();
}

// Nếu muốn giữ phần mô tả thì để thành comment như vầy:

/*
## 🚀 Giới thiệu
Dự án này được xây dựng để hoàn thành **Exercise Week 4**, bao gồm:
- ListView & GridView
- SharedPreferences
- Asynchronous programming
*/

class _AsyncLoadingScreenState extends State<AsyncLoadingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Async User Screen'),
      ),
      body: const Center(
        child: Text('Nội dung màn async ở đây'),
      ),
    );
  }
}
