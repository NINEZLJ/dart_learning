//chapter6/example_04.dart
class Person{
  int age;
  double hight;
  String name;
  //将所有参数置于可选参数列表中
  Person({this.age,this.name,this.hight});
}
void main(){
  //创建只为age属性赋值的Person类的实例
  var p1 = Person(age:10);
  //创建为name和age属性赋值的Person类的实例
  var p2 = Person(name:'jobs',age:33);
  //创建为所有属性赋值的Person类的实例
  var p3 = Person(name:'jobs',age:33,hight:1.76);
  print(p1.age);
  print(p2.name);
  print(p3.hight);
}