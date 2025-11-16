//chapter6/example_19.dart
class Vector{
  final int x, y;
  Vector(this.x, this.y);
  //覆写+操作符
  Vector operator +(Vector v) => Vector(x + v.x, y + v.y);
  //覆写-操作符
  Vector operator -(Vector v) => Vector(x - v.x, y - v.y);
  toString(){
    return 'x:$x,y:$y';
  }
}

void main(){
  final v = Vector(2, 3);
  final w = Vector(2, 2);
  //调用Vector类的+操作符
  print(v + w);
  //调用Vector类的-操作符
  print(v - w);
}