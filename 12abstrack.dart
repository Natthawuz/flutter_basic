abstract class Shape{
  double area();

 // เมธอดปกติ -- มีเนื้อหา คลาสลูกใช้ได้เลย
  void describe(){
    print("รูปนี้มีพื้นที่ ${area()} ตารางหน่วย");

  }
}

class rectangle extends Shape{
  double width , height ;
  rectangle(this.width , this.height);

  @override 
  double area() => width * height;
}

class circle extends Shape{
  double radius;
  circle(this.radius);

  @override
  double area() => 3.14159 * radius * radius;
}

void main(){
  // Shape s = Shape() ไม่สามารถสร้างobj
  Shape r = rectangle(4, 5);
  Shape c = circle(12);

  r.describe();
  c.describe();
}