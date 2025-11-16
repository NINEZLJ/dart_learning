//chapter17/deadline_server/bin/routers.dart
import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:json_string/json_string.dart';
import 'service.dart';
import 'entity.dart';
import 'utils/to_encodable.dart';
part 'routers.g.dart';
//定义路由器
class Dl{
  //实例化服务PlanService
  final PlanService _planService = PlanService();

  //GET请求 获取所有计划
  @Route.get('/plans')
  Future<Response> _getAll(Request request) async{
    var dls = await _planService.getALL();
    return Response.ok(jsonEncode(dls,toEncodable: myEncode));
  }

  //GET请求 获取指定id的计划信息
  @Route.get('/plan/<id>')
  Future<Response> _getById(Request request) async{
    var id = int.parse(params(request,'id'));
    var dl = await _planService.getById(id);
    return Response.ok(jsonEncode(dl,toEncodable: myEncode));
  }

  //POST请求 创建新计划
  @Route.post('/plan')
  Future<Response> _create(Request request) async{
    var plan1,plan2;
    await utf8.decoder.bind(request.read()).join().then((content){
      //将Json内容解码为Employee实例
      plan1 = JsonString(content).decodeAsObject(Plan.fromJson);
    });
    //创建计划 并缓存插入id
    var id = await _planService.create(plan1);
    //创建成功则通过插入id获取创建的计划
    if(id != null && id != 0){
      plan2 = await _planService.getById(id);
    }
    return Response.ok(jsonEncode(plan2,toEncodable: myEncode));
  }

  //PUT请求 更新指定id的计划信息
  @Route.put('/plan/<id>')
  Future<Response> _update(Request request) async{
    var id = int.parse(params(request,'id'));
    var plan1,plan2;
    await utf8.decoder.bind(request.read()).join().then((content){
      //将Json内容解码为Employee实例
      plan1 = JsonString(content).decodeAsObject(Plan.fromJson);
    });
    //更新计划 并返回结果
    var result = await _planService.update(plan1);
    //更新成功则通过id获取更新后的计划
    if(id != null && result){
      plan2 = await _planService.getById(id);
    }
    return Response.ok(jsonEncode(plan2,toEncodable: myEncode));
  }

  //PUT请求 更新指定id的计划的完成状态
  @Route.put('/plan/<id>/<status>')
  Future<Response> _updateStatus(Request request) async{
    //解析请求中的参数id
    var id = int.parse(params(request,'id'));
    //解析请求中的参数status
    var status = int.parse(params(request,'status'));
    //更新状态
    var result = await _planService.updateStatus(id, status);
    var plan;
    //更新成功则通过id获取更新后的计划
    if(result){
      plan = await _planService.getById(id);
    }
    return Response.ok(jsonEncode(plan,toEncodable: myEncode));
  }

  //DELETE请求 更新指定id的计划信息
  @Route.delete('/plan/<id>')
  Future<Response> _delete(Request request) async{
    var id = int.parse(params(request,'id'));
    //Map对象 用于储存响应信息
    Map res = Map();
    if(id != null){
      res.addAll({'id':id});
      //删除计划 并返回结果
      var result = await _planService.delete(id);
      //储存删除结果
      res.addAll({'delete':result});
    }
    return Response.ok(jsonEncode(res));
  }

  //拦截所有指向未知路由的请求
  @Route.all('/<ignored|.*>')
  Future<Response> _notFound(Request request) async{
    return Response.notFound('页面未找到');
  }
  //返回本路由器的处理函数
  Handler get handler => _$DlRouter(this).handler;
}