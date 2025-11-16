//chapter6/example_16.dart
class Person{
  String name;
  int age;
  //命名构造函数fromJson
  Person.fromJson(Map json){
    this.name = json['name'];
    this.age = json['age'];
    print('Person.fromJson构造函数');
  }
}

class Employee extends Person{
  num salary;
  //Person提供了构造函数
  //因此必须调用父类中的构造函数之一
  Employee.fromJson(Map json) : super.fromJson(json){
    print('Employee.fromJson构造函数');
  }
}

main(){
  Map json = {'name':'张三','age':23};
  //通过命名构造函数创建实例
  var e = Employee.fromJson(json);
  e.salary = 10968;
  print('名字:${e.name}，年龄:${e.age},薪资:${e.salary}');
}