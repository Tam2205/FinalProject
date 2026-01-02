import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/app_models.dart';

class StudentDetailScreen extends StatefulWidget {
  final HocSinh hocSinh;
  final bool isTeacher; // Nhận quyền từ MainScreen

  StudentDetailScreen({required this.hocSinh, required this.isTeacher});

  @override
  _StudentDetailScreenState createState() => _StudentDetailScreenState();
}

class _StudentDetailScreenState extends State<StudentDetailScreen> {
  List<Map<String, dynamic>> _diemList = [];

  @override
  void initState() {
    super.initState();
    _loadDiem();
  }

  _loadDiem() async {
    final db = await DatabaseHelper().database;
    final List<Map<String, dynamic>> res = await db.rawQuery(
      '''
      SELECT m.monHoc_tenMonHoc, m.monHoc_maMonHoc, d.diem_diem 
      FROM tbMonHoc m 
      LEFT JOIN tbDiem d ON m.monHoc_maMonHoc = d.monHoc_maMonHoc 
      AND d.hocSinh_maHocSinh = ?
      ''',
      [widget.hocSinh.maHS],
    );
    setState(() => _diemList = res);
  }

  // Hàm Dialog (Chỉ Giáo viên mới được gọi hàm này)
  _showEditScoreDialog(Map<String, dynamic> monHoc) {
    final TextEditingController _diemCon = TextEditingController(
      text: monHoc['diem_diem']?.toString() ?? "",
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Nhập điểm môn: ${monHoc['monHoc_tenMonHoc']}"),
        content: TextField(
          controller: _diemCon,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          autofocus: true,
          decoration: InputDecoration(hintText: "Nhập điểm (0-10)", suffixText: "/10"),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Hủy")),
          ElevatedButton(
            onPressed: () async {
              double? diem = double.tryParse(_diemCon.text);
              if (diem == null || diem < 0 || diem > 10) return;

              final db = await DatabaseHelper().database;
              await db.rawInsert(
                'INSERT OR REPLACE INTO tbDiem (hocSinh_maHocSinh, monHoc_maMonHoc, diem_diem) VALUES (?, ?, ?)',
                [widget.hocSinh.maHS, monHoc['monHoc_maMonHoc'], diem],
              );
              Navigator.pop(context);
              _loadDiem();
            },
            child: Text("Lưu điểm"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bảng điểm: ${widget.hocSinh.ten}")),
      body: Column(
        children: [
          // Banner thông báo quyền
          Container(
            padding: EdgeInsets.all(12),
            width: double.infinity,
            color: widget.isTeacher ? Colors.blue.shade50 : Colors.orange.shade50,
            child: Text(
              widget.isTeacher ? "✦ Chế độ Giáo viên: Có quyền chỉnh sửa" : "🔒 Chế độ Học sinh: Chỉ xem điểm",
              style: TextStyle(fontWeight: FontWeight.bold, color: widget.isTeacher ? Colors.blue : Colors.orange.shade900),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _diemList.length,
              itemBuilder: (context, i) {
                final item = _diemList[i];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: ListTile(
                    title: Text(item['monHoc_tenMonHoc']),
                    trailing: Text(
                      item['diem_diem']?.toString() ?? "--",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blue),
                    ),
                    onTap: () {
                      // KIỂM TRA QUYỀN TRƯỚC KHI MỞ DIALOG
                      if (widget.isTeacher) {
                        _showEditScoreDialog(item);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Chỉ giáo viên mới có quyền sửa điểm!")),
                        );
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}