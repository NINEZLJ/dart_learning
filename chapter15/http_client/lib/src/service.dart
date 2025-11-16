//chapter15/http_client/lib/src/service.dart
import 'dart:convert';
import 'package:angular/angular.dart';
import 'package:http/http.dart' as http;
import 'package:json_string/json_string.dart';

import 'employee.dart';
//服务的地址和端口
const _url = 'http://localhost:1024';

@Injectable()
class EmployeeService{
  //根据id获取雇员信息
  Future<Employee> getById(int id)async{
    var emp;
    //使用http包下的get方法发起GET请求
    await http.get('$_url/emp/$id').then((response){
      if(response.statusCode == 200){
        //response.body 将响应正文作为String返回
        //服务端返回的是Json数据
        //可以使用JsonString构造函数构建JsonString对象并解码为Employee实例
        emp = JsonString(response.body).decodeAsObject(Employee.fromJson);
      }
    });
    return emp;
  }
  //获取所有雇员信息
  Future<List<Employee>> getAll()async{
    var emps;
    await http.get('$_url/emps').then((response){
      if(response.statusCode == 200){
        emps = JsonString(response.body).decodeAsObjectList(Employee.fromJson);
      }
    });
    return emps;
  }
  //添加雇员
  Future<Employee> post(Employee emp)async{
    var new_emp;
    //使用http包下的post方法发起POST请求
    //通过body参数传递json数据
    await http.post('$_url/emp',body: jsonEncode(emp)).then((response){
      if(response.statusCode == 200){
        new_emp = JsonString(response.body).decodeAsObject(Employee.fromJson);
      }
    });
    return new_emp;
  }
}