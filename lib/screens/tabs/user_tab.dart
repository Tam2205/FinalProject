import 'package:flutter/material.dart';
import '../../database/db_helper.dart';
import '../login_screen.dart';

class UserTab extends StatefulWidget {
  final String username;
  UserTab({required this.username});

  @override
  _UserTabState createState() => _UserTabState();
}

class _UserTabState extends State<UserTab> {
  Map<String, dynamic>? userData;

  @override
  void initState() {
    super.initState();
    _getUserInfor();
  }

  _getUserInfor() async {
    final db = await DatabaseHelper().database;
    final res = await db.query('tbTaiKhoan',
        where: 'taiKhoan_ten = ?',
        whereArgs: [widget.username]);
    if (res.isNotEmpty) setState(() => userData = res.first);
  }

  // Hàm xử lý đăng xuất hoàn chỉnh
  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Đăng xuất"),
        content: Text("Bạn có chắc chắn muốn thoát tài khoản không?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Đóng thông báo
            child: Text("HỦY"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              // Xóa sạch tất cả các màn hình cũ và quay về trang đăng nhập
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
                    (route) => false,
              );
            },
            child: Text("ĐĂNG XUẤT", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cá nhân")),
      body: userData == null
          ? Center(child: CircularProgressIndicator())
          : Column(
        children: [
          SizedBox(height: 20),
          // Hiển thị ảnh đại diện hoặc icon mặc định
          CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue.shade100,
              child: Icon(Icons.person, size: 60, color: Colors.blue.shade800)
          ),
          SizedBox(height: 10),
          Text(
              userData!['taiKhoan_ten'],
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)
          ),
          Divider(height: 40),
          ListTile(
            leading: Icon(Icons.account_circle, color: Colors.blue),
            title: Text("Tên tài khoản"),
            subtitle: Text(userData!['taiKhoan_ten']),
          ),
          ListTile(
            leading: Icon(Icons.phone, color: Colors.green),
            title: Text("Số điện thoại"),
            subtitle: Text(userData!['taiKhoan_sdt'] ?? "Chưa cập nhật"),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
              ),
              onPressed: _handleLogout, // Gọi hàm xác nhận đăng xuất
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout, color: Colors.white),
                  SizedBox(width: 10),
                  Text("ĐĂNG XUẤT", style: TextStyle(color: Colors.white, fontSize: 16)),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}