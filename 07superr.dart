class Animal {
  String name;
  Animal(this.name);   // คอนสตรัคเตอร์ของคลาสแม่
}

class Dog extends Animal {
  String breed;

  Dog(String name, this.breed) : super(name);
  void info() => print("dog $name breed is: $breed");
  
  }
  void main(){
    Dog d1 = Dog("mago","glodent");
    d1.info();
  }