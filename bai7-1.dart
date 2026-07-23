import 'dart:io';

class Student {
  final String name;
  final double diemToan;
  final double diemHoa;
  final double diemLy;

  Student({
    required this.name,
    required this.diemToan,
    required this.diemHoa,
    required this.diemLy,
  });

  double diemTB() {
    return (diemToan + diemHoa + diemLy) / 3;
  }

  String xepLoai() {
    double dtb = diemTB();
    if (dtb >= 8.0) {
      return 'Giỏi';
    } else if (dtb >= 6.5) {
      return 'Khá';
    } else if (dtb >= 5.0) {
      return 'Trung bình';
    }
    return 'Yếu';
  }
}

void main() {
  List<Student> students = [];

  while (true) {
    print("1. Thêm học sinh");
    print("2. Hiển thị danh sách học sinh");
    print("3. Tìm học sinh có điểm TB cao nhất");
    print("4. Thoát");
    var option = stdin.readLineSync();

    if (option == '1') {
      print("Nhập tên học sinh: ");
      var name = stdin.readLineSync();
      print("Nhập điểm Toán: ");
      var diemToan = double.parse(stdin.readLineSync()!);
      print("Nhập điểm Hóa: ");
      var diemHoa = double.parse(stdin.readLineSync()!);
      print("Nhập điểm Lý: ");
      var diemLy = double.parse(stdin.readLineSync()!);
      students.add(
        Student(
          name: name!,
          diemToan: diemToan,
          diemHoa: diemHoa,
          diemLy: diemLy,
        ),
      );
    }

    if (option == '2') {
      for (var student in students) {
        print("Tên: ${student.name}");
        print("Điểm Toán: ${student.diemToan}");
        print("Điểm Hóa: ${student.diemHoa}");
        print("Điểm Lý: ${student.diemLy}");
        print("Điểm trung bình: ${student.diemTB()}");
        print("Xếp loại: ${student.xepLoai()}");
      }
    }

    if (option == '3') {
      if (students.isEmpty) {
        print("Danh sách rỗng");
        continue;
      }
      var maxStudent = students[0];
      for (var student in students) {
        if (student.diemTB() > maxStudent.diemTB()) {
          maxStudent = student;
        }
      }
      print("Học sinh có điểm trung bình cao nhất là: ${maxStudent.name}");
      print("Điểm trung bình: ${maxStudent.diemTB()}");
    }

    if (option == '4') {
      break;
    }
  }
}
