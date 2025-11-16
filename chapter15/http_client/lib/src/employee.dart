//chapter15/http_client/lib/src/employee.dart

import 'package:json_string/json_string.dart';

class Employee with Jsonable{
  int id;
  String name;
  num    salary;
  Employee({this.id,this.name,this.salary});
  //实现toJson方法 将对象转换为json
  @override
  Map<String,dynamic> toJson(){
    return {
      'id':id,
      'name':name,
      'salary':salary
    };
  }
  //类方法fromJson
  static Employee fromJson(Map<String,dynamic> json) =>Employee(
      id:json['id'],
      name:json['name'],
      salary:json['salary']
  );
}