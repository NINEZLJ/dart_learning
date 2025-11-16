//chapter17/deadline_server/bin/server.dart
import 'package:shelf/shelf.dart';
import 'package:shelf_exception_handler/shelf_exception_handler.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'utils/middle_cors.dart';
import 'routers.dart';

const _hostname = 'localhost';

void main() async {
  //返回路由器的处理程序
  var routerHandler = Dl().handler;
  //链接中间件和处理程序
  var handler = const Pipeline()
      .addMiddleware(exceptionHandler())
      .addMiddleware(logRequests())
      .addMiddleware(cors)
      .addHandler(routerHandler);
  //启动服务
  var server = await io.serve(handler, _hostname,1024);
  print('服务地址 http://${server.address.host}:${server.port}');
}

