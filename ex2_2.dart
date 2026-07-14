class temperature{
  double _cecius = 0;

  double get cecius => _cecius;

  set cecius(double value){
    if (value < -273.15){
      print("ปฏิเศษค่าสัมบูรณ์ < -273.15");
    }else{
      _cecius = value;
    }
  }
  double get farenheit => (_cecius *9/5) +32;
}
void main(){
  temperature t = temperature();
  t.cecius = 100;
  t.cecius = -300;
  print("temperature is : ${t.cecius}");
}