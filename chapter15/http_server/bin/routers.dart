//chapter15/http_server/bin/routers.dart
import 'dart:async' show Future;
import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:json_string/json_string.dart';
import 'employee_service.dart';
import 'employee.dart';
//将生成的文件作为本库的一部分
//该文件名作为路由生成器生成文件的依据
//当未使用library指令时 单个文件默认就是一个库
part 'routers.g.dart';

class Emp{
  //响应路由'/emp/'下带路径参数的GET请求
  @Route.get('/emp/<empId>')
  Future<Response> _getById(Request request)async{
    //解析查询参数empId
    var empId = int.parse(params(request, 'empId'));
    //根据id返回对应实例
    var emp = EmployeeService().getById(empId);
    //状态码为200 成功响应并返回Json数据
    //使用jsonEncode方法将Employee实例编码为Json数据并返回
    //jsonEncode方法是库dart:convert提供的
    return Response.ok(jsonEncode(emp));
  }
  //响应路由'/emps'下的GET请求
  @Route.get('/emps')
  Future<Response> _getAll(Request request)async{
    //返回整个列表
    var emps = EmployeeService().getAll();
    //状态码为200 成功响应
    //使用jsonEncode将emps列表编码为Json数据并返回
    return Response.ok(jsonEncode(emps));
  }
  //响应路由'/emp'下的POST请求
  @Route.post('/emp')
  Future<Response> _create(Request request)async{
    var emp;
    //request.read()方法将请求主体转化为Stream<List<int>>
    //utf8.decoder.bind()方法对Stream<List<int>>进行解码
    //join()方法用于将可能的多个数据块组合在一起
    await utf8.decoder.bind(request.read()).join().then((content){
      //将Json内容解码为Employee实例
      emp = JsonString(content).decodeAsObject(Employee.fromJson);
    });
    return Response.ok(jsonEncode(emp));
  }

  @Route.all('/<ignored|.*>')
  Future<Response> _notFound(Request request) async{
    return Response.notFound('页面未找到');
  }
  //生成的_$AppRouter函数可用于获取此对象的handler
  //用于返回此路由器的处理程序
  Handler get handler => _$EmpRouter(this).handler;
}