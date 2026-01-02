import 'package:flutter/material.dart';
import 'tabs/home_tab.dart';
import 'tabs/user_tab.dart';
import 'tabs/class_tab.dart';

class MainScreen extends StatefulWidget {
  final String username;
  final bool isTeacher;

  MainScreen({required this.username, required this.isTeacher});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // SỬA TẠI ĐÂY: Chỉ để lại 3 Tab tương ứng với 3 icon ở dưới
    final List<Widget> _tabs = [
      HomeTab(isTeacher: widget.isTeacher),
      ClassTab(),
      UserTab(username: widget.username),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _tabs,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Trang chủ"),
          BottomNavigationBarItem(icon: Icon(Icons.class_), label: "Lớp học"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Cá nhân"),
        ],
      ),
    );
  }
}