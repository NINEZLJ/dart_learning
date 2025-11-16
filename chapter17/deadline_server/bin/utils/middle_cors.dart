//chapter17/deadline_server/bin/utils/middle_cors.dart
import 'package:shelf/shelf.dart';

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