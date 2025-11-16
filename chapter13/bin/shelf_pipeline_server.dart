//chapter13/bin/shelf_pipeline_server.dart
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
void main(){
  var handler = Pipeline()
      //添加中间件
      .addMiddleware(logRequests())
      //添加自定义中间件
      .addMiddleware(middleware)
      //添加处理程序
      .addHandler(echoRequest);

  //创建适配器实例
  var server = io.serve(handler,'localhost',1024);
  //成功得到实例后打印服务主机地址与端口
  server.then((server){
    print('服务地址 http://${server.address.host}:${server.port}');
  });
}
//创建处理程序
Response echoRequest(Request request){
  //返回请求url和method作为响应
  return Response.ok('请求url:${request.url},请求方法：${request.method}');
}
//创建中间件
var middleware = createMiddleware(requestHandler: reqHandler,
    responseHandler: resHandler,errorHandler: errHandler);
//请求处理程序

//如果希望直接响应请求则通过响应信息
Response reqHandler(Request request){
  print('请求处理程序 请求Uri:${request.requestedUri}');
  //返回null表示使得request继续传递到下一个中间件或处理程序
  //否则将直接响应请求
  return null;
}
//响应处理程序
Response resHandler(Response response){
  print('响应处理程序 响应码:${response.statusCode}');
  return response;
}
//错误处理程序
Response errHandler(error,StackTrace st){
  if (error is HijackException) throw error;
  print('错误处理程序：$error');
  throw error;
}
