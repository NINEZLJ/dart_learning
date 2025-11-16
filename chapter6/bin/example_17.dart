//chapter6/example_17.dart
class Person{
  String name;
  int age;
  Person.fromJson(Map json){
    this.name = json['name'];
    this.age = json['age'];
  }
}
class Employee extends Person{
  static Map defaultData = {'name':'张三','age':23};
  num salary;
  //向父类构造函数提供表达式
  Employee() : super.fromJson(defaultData);
}
main(){
  var e = Employee();
  e.salary = 10968;
  print('名字:${e.name}，年龄:${e.age},薪资:${e.salary}');
}