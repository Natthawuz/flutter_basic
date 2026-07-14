class person{
  String? name;
  int? age;

  void display(){
    print("name $name");
    print("age $age");
  }
}

//Inheritance
class Student extends person{
    String? schoolName;

    void displaySchool(){
      print("School : ${schoolName}");
    }
}

void main() {
  var student = Student();
  student.name = "Erick cantona";
  student.age = 32;
  student.schoolName = "satit naresuan ";
  student.display();
  student.displaySchool();

}
