//chapter6/example_01.dart
//声明Point类
class Point{
  num x;
  num y;
}
void main(){
  //创建Point类的实例
  var point = Point();
  //调用属性x的setter方法
  point.x = 4;
  //调用属性x的getter方法
  print(point.x);
  //属性y的值默认为null
  print(point.y);
}