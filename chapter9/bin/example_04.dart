//chapter9/bin/example_04.dart
//导入pub包管理器提供的第三方包
import 'package:json_string/json_string.dart';
//使用json_string库中定义的mixin类Jsonable
class Person with Jsonable{
  String name;
  int age;
  Person(this.name,this.age);
  //提供toJson方法的实现
  @override
  Map<String, dynamic> toJson() {
    return {'name':name,'age':age};
  }
}
void main(){
  var p = Person('jobs',66);
  //调用toJson方法
  print(p.toJson());
}