class point{
  double x = 0;
  double y = 0;

  point(this.x ,this.y);

  point.Origin(){
    x = 0;
    y = 0;
  }
  void display(){
    print("point is X: ${x} point is Y: ${y} ");
  }
}
  void main(){
    point p1 = point(3,4);
    point p2 = point(4,8);
    p1.display();
    p2.display();
  }
  //คอนสตรัคเตอร์แบบตั้งชื่อ