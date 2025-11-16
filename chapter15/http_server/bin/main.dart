//chapter15/http_server/bin/main.dart
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'routers.dart';

void main()async{
  //路由器实例
  final service = Emp();

  //通过Pipeline对象组合中间件和单个处理程序
  var handler = Pipeline()
      //添加默认中间件 请求日志
      .addMiddleware(logRequests())
      //添加跨域中间件
      .addMiddleware(cors)
      //添加路由器实例提供的处理程序
      .addHandler(service.handler);

  //通过shelf_io.serve方法启动一个HttpServer
  var server = await io.serve(handler, 'localhost', 1024);
  print('服务地址：http://${server.address.host}:${server.port}');
}

//创建中间件 并提供corsHeaders配置
final cors = createCorsHeadersMiddleware(
    corsHeaders:{
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Expose-Headers': 'Authorization, Content-Type',
      'Access-Control-Allow-Headers': 'Authorization, Origin, X-Requested-With, Content-Type, Accept',
      'Access-Control-Allow-Methods': 'GET, POST, PUT, PATCH, DELETE'
    }
);

Middleware createCorsHeadersMiddleware({Map<String, String> corsHeaders}) {
  //未提供corsHeaders时，使用默认配置
  corsHeaders ??= {'Access-Control-Allow-Origin': '*'};

  //请求处理程序
  Response handleOptionsRequest(Request request) {
    if (request.method == 'OPTIONS') {
      return  Response.ok(null, headers: corsHeaders);
    } else {
      return null;
    }
  }

  //响应处理程序 将corsHeaders配置应用于响应
  Response addCorsHeaders(Response response) => response.change(headers: corsHeaders);

  //创建中间件并返回
  return createMiddleware(requestHandler: handleOptionsRequest, responseHandler: addCorsHeaders);
}