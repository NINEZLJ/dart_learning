//chapter13/bin/shelf_router_basic_server.dart
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

main(){
  //创建Router对象
  var app = Router();
  //使用Router类的get方法创建可以捕获路径/hello上的GET请求
  //这里的处理程序是一个匿名函数
  app.get('/hello',(Request request){
    return Response.ok('Hello World');
  });
  //通过shelf_io.serve方法启动一个HttpServer
  var server = io.serve(app.handler, 'localhost', 1024);
  //成功得到实例后打印服务主机地址与端口
  server.then((server){
    print('服务地址 http://${server.address.host}:${server.port}');
  });
}