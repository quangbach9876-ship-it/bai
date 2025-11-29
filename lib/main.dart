import 'package:flutter/material.dart';

// Các file đang nằm trực tiếp trong lib/
import 'contact_list_screen.dart';
import 'grid_view_screen.dart';
import 'shared_prefs_screen.dart';
import 'async_user_screen.dart';
// CHƯA có file factorial_isolate_screen.dart nên tạm thời bỏ import này
// import 'factorial_isolate_screen.dart';

void main() {
  runApp(const Week4App());
}

class Week4App extends StatelessWidget {
  const Week4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 4 Exercises',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <_ExerciseItem>[
      _ExerciseItem(
        title: '1. ListView Contacts',
        subtitle: 'Scrollable list of contacts with avatar',
        // 🔴 Lúc nãy anh để ContactListScreen (thiếu chữ s)
        // class trong file là ContactsListScreen → sửa lại cho đúng
        builder: (context) => const ContactsListScreen(),
      ),
      _ExerciseItem(
        title: '2. GridView Gallery',
        subtitle: 'GridView.count & GridView.extent',
        builder: (context) => const GridViewScreen(),
      ),
      _ExerciseItem(
        title: '3. Shared Preferences',
        subtitle: 'Save / Show / Clear username, age, email',
        builder: (context) => const SharedPrefsScreen(),
      ),
      _ExerciseItem(
        title: '4. Async User Loading',
        subtitle: 'Delay 3 seconds then show loaded message',
        // File async_user_screen.dart bên trong class tên là AsyncLoadingScreen
        // nhưng anh đang gọi AsyncUserScreen → sửa lại cho trùng
        builder: (context) => const AsyncLoadingScreen(),
      ),

      // BÀI 5 tạm thời comment lại vì anh chưa có file factorial_isolate_screen.dart
      // _ExerciseItem(
      //   title: '5. Factorial Isolate',
      //   subtitle: 'Compute factorial with isolate (compute)',
      //   builder: (context) => const FactorialIsolateScreen(),
      // ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Week 4 Exercises'),
      ),
      body: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            title: Text(item.title),
            subtitle: Text(item.subtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: item.builder),
              );
            },
          );
        },
      ),
    );
  }
}

class _ExerciseItem {
  final String title;
  final String subtitle;
  final WidgetBuilder builder;

  _ExerciseItem({
    required this.title,
    required this.subtitle,
    required this.builder,
  });
}
