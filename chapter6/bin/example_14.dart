//chapter6/example_14.dart
class Circle{
  final pi = 3.14;
  num r;
  //定义getter方法
  num get area => 2*pi*r;
  //定义setter方法
  set area(num area)=> r = area/(2*pi);
  Circle(this.r);
}

void main(){
  //创建Circle类的实例
  var c = Circle(9);
  //调用属性area的getter方法
  print('面积：${c.area}');
  //调用属性area的setter方法
  c.area = 30;
  print('半径：${c.r}');
}