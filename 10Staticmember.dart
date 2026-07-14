class circle{
  static const double pi = 3.14159;
  double radius;
  circle (this.radius);

  static double area(double r){
    return pi * r * r;
  }
}
void main(){
  print("ค่า pi = ${circle.pi}");
  print("พื้นที่วงกลม : ${circle.area(6)}");
}