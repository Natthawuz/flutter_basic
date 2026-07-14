class Student{
  int? Id_Student;
  String? name;
  int? age;
  double? grad;

  //constructor
  Student(String name,int age,double grad){
    this.name = name;
    this.age = age;
    this.grad =grad;
  }
  void displayInfo (){
  print("name is : $name");
  print("age is : $age");
  print("grad is : $grad");
  }
  void display(){
    print(":::::::::::::::::::::::::::");
  }
}

void main(){
  Student d1 = Student('John Stone', 25, 2.5);
  Student d2 = Student('Haland', 25, 2.5);
  Student d3 = Student('Lionel Messi', 38, 4);
  d1.displayInfo();
  print("::::::::::::::::::::::::::");
  d2.displayInfo();
  print("::::::::::::::::::::::::::");
  d3.displayInfo();
  print("::::::::::::::::::::::::::");
}