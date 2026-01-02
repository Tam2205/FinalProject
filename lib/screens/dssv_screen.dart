import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/app_models.dart';
import 'student_detail_screen.dart';

class DSSVScreen extends StatefulWidget {
  final String maLop;
  final bool isTeacher;
  DSSVScreen({required this.maLop , required this.isTeacher});

  @override
  _DSSVScreenState createState() => _DSSVScreenState();
}

class _DSSVScreenState extends State<DSSVScreen> {
  List<HocSinh> _listHS = [];
  final TextEditingController _hoCon = TextEditingController();
  final TextEditingController _tenCon = TextEditingController();

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  _refreshData() async {
    final db = await DatabaseHelper().database;
    final List<Map<String, dynamic>> maps = await db.query(
        'tbHocSinh',
        where: 'lop_maLop = ?',
        whereArgs: [widget.maLop]
    );
    setState(() {
      _listHS = maps.map((e) => HocSinh.fromMap(e)).toList();
    });
  }

  _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Thêm học sinh"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _hoCon, decoration: InputDecoration(labelText: "Họ")),
            TextField(controller: _tenCon, decoration: InputDecoration(labelText: "Tên")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Hủy")),
          ElevatedButton(
            onPressed: () async {
              final db = await DatabaseHelper().database;
              await db.insert('tbHocSinh', {
                'hocSinh_ho': _hoCon.text,
                'hocSinh_ten': _tenCon.text,
                'hocSinh_phai': 'Nam', // Mặc định hoặc thêm radio button
                'hocSinh_ngaySinh': '01/01/2005',
                'lop_maLop': widget.maLop,
              });
              _hoCon.clear(); _tenCon.clear();
              Navigator.pop(context);
              _refreshData();
            },
            child: Text("Thêm"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lớp: ${widget.maLop}")),
      body: ListView.builder(
        itemCount: _listHS.length,
        itemBuilder: (context, i) {
          final hs = _listHS[i];
          return ListTile(
            leading: CircleAvatar(child: Text(hs.ten[0])),
            title: Text("${hs.ho} ${hs.ten}"),
            subtitle: Text("Mã HS: ${hs.maHS}"),
            onTap: () {
              // Chuyển sang màn hình chi tiết điểm
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => StudentDetailScreen(hocSinh: hs, isTeacher: widget.isTeacher),
              ));
            },
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () async {
                final db = await DatabaseHelper().database;
                await db.delete('tbHocSinh', where: 'hocSinh_maHocSinh = ?', whereArgs: [hs.maHS]);
                _refreshData();
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: Icon(Icons.person_add),
      ),
    );
  }
}