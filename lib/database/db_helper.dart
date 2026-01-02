import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  initDB() async {
    String path = join(await getDatabasesPath(), 'student_score.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // 1. Tạo các bảng
        await db.execute('''CREATE TABLE tbTaiKhoan (
          taiKhoan_ten TEXT PRIMARY KEY, 
          taiKhoan_matKhau TEXT, 
          taiKhoan_sdt TEXT, 
          taiKhoan_anh BLOB
        )''');

        await db.execute('''CREATE TABLE tbLop (
          lop_maLop TEXT PRIMARY KEY, 
          lop_chuNhiem TEXT
        )''');

        await db.execute('''CREATE TABLE tbHocSinh (
          hocSinh_maHocSinh INTEGER PRIMARY KEY AUTOINCREMENT, 
          hocSinh_ho TEXT, 
          hocSinh_ten TEXT, 
          hocSinh_phai TEXT, 
          hocSinh_ngaySinh TEXT, 
          lop_maLop TEXT
        )''');

        await db.execute('''CREATE TABLE tbMonHoc (
          monHoc_maMonHoc INTEGER PRIMARY KEY AUTOINCREMENT, 
          monHoc_tenMonHoc TEXT, 
          monHoc_heSo INTEGER
        )''');

        await db.execute('''CREATE TABLE tbDiem (
          hocSinh_maHocSinh INTEGER, 
          monHoc_maMonHoc INTEGER, 
          diem_diem REAL, 
          PRIMARY KEY (hocSinh_maHocSinh, monHoc_maMonHoc)
        )''');

        // --- CHÈN DỮ LIỆU MẪU ---

        // 2. Chèn tài khoản
        await db.execute("INSERT OR IGNORE INTO tbTaiKhoan VALUES ('admin', '123', '0123456789', null)");
        await db.execute("INSERT OR IGNORE INTO tbTaiKhoan VALUES ('GiaHuy','123456','0347360427',null)");
        await db.execute("INSERT OR IGNORE INTO tbTaiKhoan VALUES ('TranHuy','123456','0334704530',null)");
        await db.execute("INSERT OR IGNORE INTO tbTaiKhoan VALUES ('vu','123456','0327551251',null)");
        await db.execute("INSERT OR IGNORE INTO tbTaiKhoan VALUES ('sang','123456','0933545121',null)");

        // 3. Chèn Lớp học
        await db.execute("INSERT OR IGNORE INTO tbLop VALUES ('12A1', 'Lù Vĩnh Trường')");
        await db.execute("INSERT OR IGNORE INTO tbLop VALUES ('12A2', 'Nguyễn Hải Nam')");
        await db.execute("INSERT OR IGNORE INTO tbLop VALUES ('12A3', 'Nguyễn Lương Vũ')");
        await db.execute("INSERT OR IGNORE INTO tbLop VALUES ('12A4', 'Huỳnh Phước Sang')");
        await db.execute("INSERT OR IGNORE INTO tbLop VALUES ('12A5', 'Bùi Trọng Nghĩa')");
        await db.execute("INSERT OR IGNORE INTO tbLop VALUES ('12A6', 'Nguyễn Văn Tuấn')");

        // 4. Chèn Học sinh (Đã sửa lại khớp với 6 cột của bảng tbHocSinh)
        List<String> insertStudents = [
          // Lớp 12A1
          "INSERT OR IGNORE INTO tbHocSinh VALUES (1,'Nguyễn Văn','Tèo','Nam','20/05/2005','12A1')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (2,'Nguyễn Văn','Sang','Nam','20/05/2005','12A1')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (3,'Nguyễn Thị','Thắm','Nữ','20/05/2005','12A1')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (4,'Lưu Văn','Tuấn','Nam','20/05/2005','12A1')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (5,'Nguyễn Văn','Trường','Nam','20/05/2005','12A1')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (6,'Phạm Văn','Tú','Nam','20/05/2005','12A1')",
          // Lớp 12A2
          "INSERT OR IGNORE INTO tbHocSinh VALUES (7,'Nguyễn Văn','Tèo','Nam','20/05/2005','12A2')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (8,'Trần Quốc','Trưởng','Nam','20/05/2005','12A2')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (9,'Nguyễn Thị','Thắm','Nữ','20/05/2005','12A2')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (10,'Lưu Văn','Tuấn','Nam','20/05/2005','12A2')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (11,'Nguyễn Văn','Trường','Nam','20/05/2005','12A2')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (12,'Phạm Văn','Tú','Nam','20/05/2005','12A2')",
          // Lớp 12A3
          "INSERT OR IGNORE INTO tbHocSinh VALUES (13,'Nguyễn Văn','Tèo','Nam','20/05/2005','12A3')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (14,'Nguyễn Văn','Vũ','Nam','20/05/2005','12A3')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (15,'Nguyễn Thị','Thắm','Nữ','20/05/2005','12A3')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (16,'Lưu Văn','Tuấn','Nam','20/05/2005','12A3')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (17,'Nguyễn Vĩnh','Trường','Nam','20/05/2005','12A3')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (18,'Phạm Văn','Tú','Nam','20/05/2005','12A3')",
          // Lớp 12A4
          "INSERT OR IGNORE INTO tbHocSinh VALUES (19,'Nguyễn Văn','Tèo','Nam','20/05/2005','12A4')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (20,'Nguyễn Văn','Tý','Nam','20/05/2005','12A4')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (21,'Nguyễn Thị','Thắm','Nữ','20/05/2005','12A4')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (22,'Lưu Văn','Tuấn','Nam','20/05/2005','12A4')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (23,'Nguyễn Văn','Tèo','Nam','20/05/2005','12A4')",
          "INSERT OR IGNORE INTO tbHocSinh VALUES (24,'Phạm Văn','Tú','Nam','20/05/2005','12A4')",
        ];
        for (var sql in insertStudents) { await db.execute(sql); }

        // 5. Chèn Môn học
        List<String> insertSubjects = [
          "INSERT OR IGNORE INTO tbMonHoc VALUES (1, 'Toán', 2)",
          "INSERT OR IGNORE INTO tbMonHoc VALUES (1, 'Anh Văn', 2)",
          "INSERT OR IGNORE INTO tbMonHoc VALUES (2, 'Vật lý', 2)",
          "INSERT OR IGNORE INTO tbMonHoc VALUES (3, 'Hóa học', 2)",
          "INSERT OR IGNORE INTO tbMonHoc VALUES (1, 'Sinh Học', 2)",
          "INSERT OR IGNORE INTO tbMonHoc VALUES (4, 'Ngữ Văn', 2)",
          "INSERT OR IGNORE INTO tbMonHoc VALUES (5, 'Lịch Sử', 1)",
          "INSERT OR IGNORE INTO tbMonHoc VALUES (6, 'Địa Lý', 1)",
          "INSERT OR IGNORE INTO tbMonHoc VALUES (1, 'Tin Học', 2)",
          "INSERT OR IGNORE INTO tbMonHoc VALUES (1, 'GDCD', 2)",
          "INSERT OR IGNORE INTO tbMonHoc VALUES (7, 'GDQP', 1)",
        ];
        for (var sql in insertSubjects) { await db.execute(sql); }

        print("Database Created and Initialized with Full Sample Data");
      },
    );
  }
}