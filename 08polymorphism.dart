class Animal{
  void eat(){
    print("animai eating food");

  }
}
class dog extends Animal{
  @override
  void eat(){
    print("Dog eating a bone");
  }
}

class cat extends Animal{
  @override
  void eat(){
    print("Cat eating a fish");
  }
}
void main(){
  Animal a = Animal();
  dog d = dog();
  cat c = cat();

  a.eat();
  d.eat();
  c.eat();

}
