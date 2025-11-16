//chapter15/http_server/bin/employee.dart
//也用作 chapter15/http_client/lib/src/employee.dart
import 'package:json_string/json_string.dart';
//使用mixin Jsonable
class Employee with Jsonable{
  final int id;
  String name;
  num    salary;
  Employee({this.id,this.name,this.salary});

  //实现toJson方法 将模型转换为json 转码器
  @override
  Map<String,dynamic> toJson(){
    //返回json对象
    return {
      'id':id,
      'name':name,
      'salary':salary
    };
  }

  //类方法fromJson 将json转换为模型 解码器
  static Employee fromJson(Map<String,dynamic> json){
    //返回Employee实例
    return Employee(
        id:json['id'],
        name:json['name'],
        salary:json['salary']
    );
  }
}