//chapter17/deadline_web/lib/src/plan/plan_service.dart
import 'dart:async';
import 'dart:convert';
import 'package:angular/core.dart';
import 'package:http/http.dart' as http;
import 'package:json_string/json_string.dart';
import 'entity.dart';

//请求服务器地址和端口
const _url = 'http://localhost:1024';
//定义服务
@Injectable()
class PlanService{

  //从服务器获取所有计划
  Future<List<Plan>> getAll() async{
    var plans;
    await http.get('$_url/plans').then((response){
       if(response.statusCode == 200){
         //解析服务器响应信息 转换为Plan对象集合
         plans =  JsonString(response.body).decodeAsObjectList(Plan.fromJson);
       }
    });
    return plans;
  }

  //根据指定id从服务器获取单个计划
  Future<Plan> getById(int id)async{
    var plan;
    await http.get('$_url/plan/$id').then((response){
      if(response.statusCode == 200){
        //解析服务器响应信息 转换为Plan对象
        plan = JsonString(response.body).decodeAsObject(Plan.fromJson);
      }
    });
    return plan;
  }

  //提交创建请求
  Future<Plan> post(Plan pl)async{
    var plan;
    await http.post('$_url/plan',body:jsonEncode(pl)).then((response){
      if(response.statusCode == 200){
        //解析服务器响应信息 转换为Plan对象
        plan = JsonString(response.body).decodeAsObject(Plan.fromJson);
      }
    });
    return plan;
  }

  //更新计划
  Future<Plan> put(Plan pl)async{
    var plan;
    await http.put('$_url/plan/${pl.id}',body: jsonEncode(pl)).then((response){
      if(response.statusCode == 200){
        plan = JsonString(response.body).decodeAsObject(Plan.fromJson);
      }
    });
    return plan;
  }

  //更新计划的完成状态
  Future<Plan> putStatus(int id,int status)async{
    var plan;
    await http.put('$_url/plan/$id/$status').then((response){
      if(response.statusCode == 200){
        plan = JsonString(response.body).decodeAsObject(Plan.fromJson);
      }
    });
    return plan;
  }

  //删除计划
  Future<bool> delete(int id)async{
    var result = false;
    await http.delete('$_url/plan/$id').then((response){
      if(response.statusCode == 200){
        //解析服务器响应信息 转换为Map集合
        var map = JsonString(response.body).decodedValueAsMap;
        if(map != null) {
          //获取删除结果
          result = map['delete'];
        }
      }
    });
    return result;
  }
}
