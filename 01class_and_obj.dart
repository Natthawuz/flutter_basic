class Student{
  String? name;
  int? age;
  double? grad;

  void displayInfo (){
  print("name is : $name");
  print("age is : $age");
  print("grad is : $grad");
  }
}

void main(){
  Student d1 = Student();
  d1.name = "natthawut jaiyen" ;
  d1.age = 20 ;
  d1.grad = 2.69 ;

  Student d2 = Student();
  d2.name = "Nonthawat Jaiyen" ;
  d2.age = 21;
  d2.grad = 3.2;

  d1.displayInfo();
  print("${d2.name} Agre is : ${d2.age} Grad is : ${d2.grad}");
}