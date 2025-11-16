//chapter6/example_08.dart
class Point{
  num x,y;
  //该类的主构造函数
  Point(this.x, this.y);
  //委托实现给主构造函数
  Point.alongXAxis(num x) : this(x,0);
}
main(){
  var p = Point.alongXAxis(6);
  print('p:(${p.x},${p.y})');
}
