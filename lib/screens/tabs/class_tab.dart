import 'package:flutter/material.dart';
import '../../database/db_helper.dart';

class ClassTab extends StatefulWidget {
  @override
  _ClassTabState createState() => _ClassTabState();
}

class _ClassTabState extends State<ClassTab> {
  List<Map<String, dynamic>> _classList = [];
  final TextEditingController _maLopCon = TextEditingController();
  final TextEditingController _gvcnCon = TextEditingController();

  _refreshData() async {
    final db = await DatabaseHelper().database;
    final res = await db.query('tbLop');
    setState(() => _classList = res);
  }

  @override
  void initState() { super.initState(); _refreshData(); }

  _addClass() async {
    final db = await DatabaseHelper().database;
    await db.insert('tbLop', {'lop_maLop': _maLopCon.text, 'lop_chuNhiem': _gvcnCon.text});
    _maLopCon.clear(); _gvcnCon.clear();
    _refreshData();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quản lý Lớp")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(null), // null để thêm mới
        child: Icon(Icons.add),
      ),
      body: _classList.isEmpty
          ? Center(child: Text("Không có dữ liệu lớp học"))
          : ListView.builder(
        itemCount: _classList.length,
        itemBuilder: (context, i) {
          final item = _classList[i];
          return Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              title: Text("Lớp: ${item['lop_maLop']}", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("GVCN: ${item['lop_chuNhiem']}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _showForm(item['lop_maLop']), // Chế độ sửa
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      final db = await DatabaseHelper().database;
                      await db.delete('tbLop', where: 'lop_maLop = ?', whereArgs: [item['lop_maLop']]);
                      _refreshData();
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  _showForm(Map<String, dynamic>? item) {
    if (item != null) {
      // Nếu có dữ liệu truyền vào -> Chế độ Sửa
      _maLopCon.text = item['lop_maLop'];
      _gvcnCon.text = item['lop_chuNhiem'];
    } else {
      // Không có dữ liệu -> Chế độ Thêm mới
      _maLopCon.clear();
      _gvcnCon.clear();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 15, right: 15, top: 15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _maLopCon,
              decoration: InputDecoration(labelText: "Mã Lớp"),
              enabled: item == null, // Không cho sửa Mã lớp nếu là chế độ Sửa (vì là Primary Key)
            ),
            TextField(controller: _gvcnCon, decoration: InputDecoration(labelText: "GV Chủ nhiệm")),
            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: () async {
                  final db = await DatabaseHelper().database;
                  if (item == null) {
                    // Thêm mới
                    await db.insert('tbLop', {'lop_maLop': _maLopCon.text, 'lop_chuNhiem': _gvcnCon.text});
                  } else {
                    // Cập nhật
                    await db.update(
                        'tbLop',
                        {'lop_chuNhiem': _gvcnCon.text},
                        where: 'lop_maLop = ?',
                        whereArgs: [item['lop_maLop']]
                    );
                  }
                  _refreshData();
                  Navigator.pop(context);
                },
                child: Text(item == null ? "Lưu mới" : "Cập nhật")
            )
          ],
        ),
      ),
    );
  }
}