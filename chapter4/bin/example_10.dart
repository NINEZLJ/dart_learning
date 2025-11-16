//chapter4/example_10.dart
//定义类Point
class Point{
  int  x,y;
  Point(this.x,this.y);
}
//定义顶层函数printTime
void printTime() {
  print(DateTime.now());
}
void main() {
  //通过使用()运算符标识调用的是函数
  printTime();

  var ls = [1, 2, 3];
  //通过[]运算符访问ls数组的第一个元素
  var  a = ls[0];

  var  p1 = Point(3,6);
  //通过.运算符访问p1的成员x
  print('${p1.x}');

  var p2;
  //通过?.运算符访问p2的成员x
  //因为p2没有成员x 所以返回null
  print('${p2?.x}');
}