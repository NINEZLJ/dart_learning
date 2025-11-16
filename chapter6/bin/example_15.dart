//chapter6/example_15.dart
class Person{
  String name;
  int age;
}
//继承Person类
class Employee extends Person{
  num salary;
}
void main(){
  var emp = Employee();
  //判断emp是否是类Person子类的实例
  print(emp is Person);
}