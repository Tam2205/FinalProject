import 'dart:typed_data';

class TaiKhoan {
  String tenTaiKhoan;
  String matKhau;
  String? sdt;
  Uint8List? anh;

  TaiKhoan({required this.tenTaiKhoan, required this.matKhau, this.sdt, this.anh});
}

class Lop {
  String maLop;
  String chuNhiem;
  Lop({required this.maLop, required this.chuNhiem});
}

class HocSinh {
  int? maHS;
  String ho, ten, phai, ngaySinh, maLop;

  HocSinh({this.maHS, required this.ho, required this.ten, required this.phai, required this.ngaySinh, required this.maLop});

  // Chuyển từ Map (Database) sang Object
  factory HocSinh.fromMap(Map<String, dynamic> map) => HocSinh(
    maHS: map['hocSinh_maHocSinh'],
    ho: map['hocSinh_ho'],
    ten: map['hocSinh_ten'],
    phai: map['hocSinh_phai'],
    ngaySinh: map['hocSinh_ngaySinh'],
    maLop: map['lop_maLop'],
  );
}

class MonHoc {
  String maMH, tenMH;
  int heSo;
  MonHoc({required this.maMH, required this.tenMH, required this.heSo});
}

class DiemDTO {
  String maMH, tenMH;
  double diem;
  DiemDTO({required this.maMH, required this.tenMH, required this.diem});
}