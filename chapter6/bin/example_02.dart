//chapter6/example_02.dart
class Point{
  num x;
  num y;
  //定义类属性z,也可称作类变量z
  static double z = 1;
}
void main(){
  //直接通过类来访问类属性z
  print(Point.z);
  //调用类属性z的setter方法来修改值
  Point.z =10;
  //查看类属性z修改后的值
  print(Point.z);
}