//chapter4/example_04.dart
//定义类Car
class Car{
  String  length;
  String  color;
}
//定义类Taxi 继承类Car
class Taxi extends Car{
  double  fee;
}
void main(){
  var  t = Taxi();
  (t as Car).color = 'RED';
  print('变量t的引用对象运行时类型为：${t.runtimeType}');
  print('t的引用对象是类Car的子类:${t is Car}');
  print('t as Car运行时类型为：${(t as Car).runtimeType}');
}