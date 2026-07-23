import 'dart:io';

double tinhDTB(double toan, double ly, double hoa) {
  return (toan + ly + hoa) / 3;
}

String xepLoai(double dtb) {
  if (dtb >= 8.0) {
    return 'Giỏi';
  } else if (dtb >= 6.5) {
    return 'Khá';
  } else if (dtb >= 5.0) {
    return 'Trung bình';
  }
  return 'Yếu';
}

void main() {
  stdout.write('Nhập họ tên sinh viên: ');
  String hoTen = stdin.readLineSync() ?? '';

  stdout.write('Nhập điểm toán: ');
  double diemToan = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Nhập điểm lý: ');
  double diemLy = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Nhập điểm hóa: ');
  double diemHoa = double.parse(stdin.readLineSync() ?? '0');

  double dtb = tinhDTB(diemToan, diemLy, diemHoa);
  String loai = xepLoai(dtb);

  print('THÔNG TIN SINH VIÊN');
  print('Họ tên: $hoTen');
  print('Điểm Toán: $diemToan, Lý: $diemLy, Hóa: $diemHoa');
  print('Điểm trung bình: $dtb');
  print('Xếp loại: $loai');

  if (diemToan < 4.0 || diemLy < 4.0 || diemHoa < 4.0) {
    print('Trạng thái: Trượt môn');
  }
}
