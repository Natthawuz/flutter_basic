class Employee {
  String name;

  Employee(this.name);

  // เมธอดของคลาสแม่ คืนค่า 0.0 เป็นค่าเริ่มต้น
  double calculateSalary() {
    return 0.0;
  }
}

class FullTimeEmployee extends Employee {
  double monthlySalary;

  // ส่งค่า name ไปให้คอนสตรัคเตอร์ของคลาสแม่ด้วย super
  FullTimeEmployee(String name, this.monthlySalary) : super(name);

  @override
  double calculateSalary() {
    return monthlySalary;
  }
}

class PartTimeEmployee extends Employee {
  double hourlyRate;
  int hoursWorked;

  PartTimeEmployee(String name, this.hourlyRate, this.hoursWorked)
    : super(name);

  @override
  double calculateSalary() {
    return hourlyRate * hoursWorked;
  }
}

void main() {
  // สร้างคอลเลกชันที่ประกาศชนิดเป็นคลาสแม่ (Dynamic Dispatch)
  List<Employee> employees = [
    FullTimeEmployee('Natthawut', 30000.0),
    PartTimeEmployee('Somsak', 150.0, 80), // 150 บาท * 80 ชั่วโมง
    FullTimeEmployee('Alice', 45000.0),
  ];

  print('=== รายงานเงินเดือนพนักงานประจำเดือน ===');

  // วนลูปแสดงผลโดยใช้พหุสัณฐาน (Polymorphism)
  for (Employee emp in employees) {
    print(
      'พนักงาน: ${emp.name} | เงินเดือนสุทธิ: ${emp.calculateSalary()} บาท',
    );
  }
}

/*
แบบฝึกหัดที่ 3: การสืบทอดและพหุสัณฐาน (Inheritance & Polymorphism)
สร้างคลาสแม่ Employee ที่มีเมธอด calculateSalary() แล้วสร้างคลาสลูก FullTimeEmployee และ PartTimeEmployee ที่คำนวณเงินเดือนต่างวิธีกัน 
จากนั้นเก็บพนักงานทั้งหมดใน List<Employee> แล้ววนลูปแสดงเงินเดือน  ชื่อไฟล์: ex2_1_3_employee.dart 
คำแนะนำ: ใช้ @override ในการเขียนเมธอดทับ และแสดงพลังของพหุสัณฐานผ่านการวนลูป

 */