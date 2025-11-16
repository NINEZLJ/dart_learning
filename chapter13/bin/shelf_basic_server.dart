//chapter13/bin/shelf_basic_server.dart
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
void main(){
  //创建处理程序
  Response echoRequest(Request request) {
    //返回请求url和method作为响应
    return Response.ok('请求url:${request.url},请求方法：${request.method}');
  }
  //创建适配器实例
  var server = io.serve(echoRequest,'localhost',1024);
  //成功得到实例后打印服务主机地址与端口
  server.then((server){
    print('服务地址 http://${server.address.host}:${server.port}');
  });
}
