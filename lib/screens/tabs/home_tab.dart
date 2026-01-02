import 'package:flutter/material.dart';
import '../../database/db_helper.dart';
import '../dssv_screen.dart';

class HomeTab extends StatefulWidget {
  final bool isTeacher;
  HomeTab({required this.isTeacher});

  @override
  _HomeTabState createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  List<String> listMaLop = [];
  String? selectedClass;

  @override
  void initState() {
    super.initState();
    _loadClasses();
  }

  _loadClasses() async {
    final db = await DatabaseHelper().database;
    final List<Map<String, dynamic>> maps = await db.query('tbLop');
    setState(() {
      listMaLop = maps.map((e) => e['lop_maLop'].toString()).toList();
      if (listMaLop.isNotEmpty) selectedClass = listMaLop[0];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Trang chủ")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("CHỌN LỚP HỌC", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              if (listMaLop.isEmpty)
                Text("Đang tải dữ liệu lớp học...")
              else
                DropdownButton<String>(
                  value: selectedClass,
                  isExpanded: true,
                  items: listMaLop.map((String value) {
                    return DropdownMenuItem<String>(value: value, child: Text(value));
                  }).toList(),
                  onChanged: (val) => setState(() => selectedClass = val),
                ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (selectedClass != null) {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => DSSVScreen(
                          maLop: selectedClass!,
                          isTeacher: widget.isTeacher // SỬA: Đã dùng biến động
                      ),
                    ));
                  }
                },
                child: Text("XÁC NHẬN"),
              )
            ],
          ),
        ),
      ),
    );
  }
}