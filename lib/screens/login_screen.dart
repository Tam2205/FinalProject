import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import 'main_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final userCon = TextEditingController();
  final passCon = TextEditingController();

  _login() async {
    // Lấy thông tin từ TextField
    String user = userCon.text.trim();
    String pass = passCon.text.trim();

    if (user.isEmpty || pass.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Vui lòng nhập đầy đủ thông tin!")));
      return;
    }

    final db = await DatabaseHelper().database;

    // Kiểm tra tài khoản trong bảng tbTaiKhoan
    var res = await db.query('tbTaiKhoan',
        where: 'taiKhoan_ten = ? AND taiKhoan_matKhau = ?',
        whereArgs: [user, pass]);

    if (res.isNotEmpty) {
      // KIỂM TRA QUYỀN TẠI ĐÂY:
      // Nếu username là 'admin' -> Giáo viên (isTeacher = true)
      // Nếu username khác 'admin' -> Học sinh (isTeacher = false)
      bool checkTeacher = (user.toLowerCase() == 'admin');

      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (c) => MainScreen(
                username: user,
                isTeacher: checkTeacher, // Truyền quyền sang MainScreen
              )
          )
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Tài khoản hoặc mật khẩu không đúng!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Đăng Nhập")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: userCon, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: passCon, decoration: InputDecoration(labelText: "Password"), obscureText: true),
            ElevatedButton(onPressed: _login, child: Text("Đăng nhập"))
          ],
        ),
      ),
    );
  }
}