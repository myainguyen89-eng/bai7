import 'dart:io';

void hienThiThongTin(String ten, double gia, int soLuong) {
  print('THÔNG TIN SẢN PHẨM');
  print('Tên sản phẩm: $ten');
  print('Giá tiền: $gia');
  print('Số lượng trong kho: $soLuong');
}

void banSanPham(String ten, double gia, int soLuongKho, int soLuongBan) {
  if (soLuongKho >= soLuongBan) {
    int conLai = soLuongKho - soLuongBan;
    double thanhTien = gia * soLuongBan;
    print('Bán thành công $soLuongBan $ten!');
    print('Thành tiền: $thanhTien');
    print('Số lượng còn lại trong kho: $conLai');
  } else {
    print('Lỗi: Số lượng hàng không đủ để bán.');
  }
}

void main() {
  stdout.write('Nhập tên sản phẩm: ');
  String tenSp = stdin.readLineSync() ?? '';

  stdout.write('Nhập giá tiền: ');
  double gia = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Nhập số lượng trong kho: ');
  int soLuong = int.parse(stdin.readLineSync() ?? '0');

  hienThiThongTin(tenSp, gia, soLuong);

  stdout.write('Nhập số lượng cần bán: ');
  int soLuongBan = int.parse(stdin.readLineSync() ?? '0');

  banSanPham(tenSp, gia, soLuong, soLuongBan);
}
