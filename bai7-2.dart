import 'dart:io';

class Product {
  String ten;
  double gia;
  int soLuong;

  Product({
    required this.ten,
    required this.gia,
    required this.soLuong,
  });

  void hienThiThongTin() {
    print('THÔNG TIN SẢN PHẨM');
    print('Tên sản phẩm: $ten');
    print('Giá tiền: $gia');
    print('Số lượng trong kho: $soLuong');
  }

  void banSanPham(int soLuongBan) {
    if (soLuong >= soLuongBan) {
      soLuong -= soLuongBan;
      double thanhTien = gia * soLuongBan;
      print('Bán thành công $soLuongBan $ten!');
      print('Thành tiền: $thanhTien');
      print('Số lượng còn lại trong kho: $soLuong');
    } else {
      print('Lỗi: Số lượng hàng không đủ để bán.');
    }
  }
}

void main() {
  List<Product> products = [];

  while (true) {
    print("1. Thêm sản phẩm");
    print("2. Hiển thị danh sách sản phẩm");
    print("3. Bán sản phẩm");
    print("4. Thoát");
    var option = stdin.readLineSync();

    if (option == '1') {
      stdout.write('Nhập tên sản phẩm: ');
      String ten = stdin.readLineSync() ?? '';

      stdout.write('Nhập giá tiền: ');
      double gia = double.parse(stdin.readLineSync() ?? '0');

      stdout.write('Nhập số lượng trong kho: ');
      int soLuong = int.parse(stdin.readLineSync() ?? '0');

      products.add(
        Product(
          ten: ten,
          gia: gia,
          soLuong: soLuong,
        ),
      );
      print('Thêm sản phẩm thành công!\n');
    }

    if (option == '2') {
      if (products.isEmpty) {
        print('Danh sách sản phẩm rỗng.\n');
        continue;
      }
      for (var product in products) {
        product.hienThiThongTin();
      }
    }

    if (option == '3') {
      if (products.isEmpty) {
        print('Danh sách sản phẩm rỗng.\n');
        continue;
      }
      stdout.write('Nhập tên sản phẩm cần bán: ');
      String tenBan = stdin.readLineSync() ?? '';

      var index = products.indexWhere(
        (p) => p.ten.toLowerCase() == tenBan.toLowerCase(),
      );

      if (index != -1) {
        stdout.write('Nhập số lượng cần bán: ');
        int soLuongBan = int.parse(stdin.readLineSync() ?? '0');
        products[index].banSanPham(soLuongBan);
      } else {
        print('Không tìm thấy sản phẩm tên "$tenBan".\n');
      }
    }

    if (option == '4') {
      break;
    }
  }
}
