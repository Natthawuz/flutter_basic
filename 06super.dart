class Car{
  String? name;
  String? model;
  double? price;
}

class Tesla extends Car{
  String? License;

  void displaycar(){
    print("$name model : $model License : $License");
  }
}

class Model3 extends Tesla{
  String? color;

  void displaycar(){
    super.displaycar();
    print("Colour is : $color");
  }
}
void main(){
  var model3 = Model3();
  model3.name = "Tesla";
  model3.model = "3";
  model3.price = 1390000;
  model3.License = "ABC 999";
  model3.color = "black 009";

  model3.displaycar();
}
