//chapter13/bin/shelf_router_server.dart
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

main(){
  //创建Router对象
  var app = App();
  //通过shelf_io.serve方法启动一个HttpServer
  var server = io.serve(app.handler, 'localhost', 1024);
  //成功得到实例后打印服务主机地址与端口
  server.then((server){
    print('服务地址 http://${server.address.host}:${server.port}');
  });
}

class App{
  //返回处理程序
  Handler get  handler{
    //创建Router对象
    final app = Router();

    //可以将参数名paramName放在<>中以在路径中指定参数
    app.get('/users/<userName>/whoami',(Request request) async{
      //可以使用params(request,param)读取匹配参数的值
      var userName = params(request, 'userName');
      return Response.ok('你是${userName}');
    });

    //可以将URL参数传入处理程序
    app.get('/users/<userName>/sayhello', (Request request, String userName) async{
      return Response.ok('你好${userName}');
    });

    //可以在URL中指定多个参数
    //处理程序必需按URL中出现的顺序接收所有参数或者一个也不接收
    app.get('/users/<userName>/<userId>',(Request request, String userName,String userId) async{
      return Response.ok('你好${userName},${userId}');
    });

    //可以使用<paramName|REGEXP>指定自定义正则表达式，其中REGEXP是正则表达式（省略^和$）
    //如果未指定正则表达式，将使用'[^ /]'
    app.get('/users/<userName>/messages/<msgId|[0-9]+>',(Request request) async{
      var userName = params(request, 'userName');
      var msgId = int.parse(params(request, 'msgId'));
      return Response.ok('userName:${userName},msgId:${msgId}');
    });

    //将art路由器安装到现有路由器上
    //前缀可以使用根路径/
    app.mount('/article/', Art().router);
    //捕获所有请求并过滤掉已定义的路由
    app.all('/<ignored|.*>', (Request request) {
      return Response.notFound('页面未发现');
    });

    //返回处理程序 它会将请求路由匹配到已注册的处理程序上
    return app.handler;
  }
}
class Art{
  //返回路由器
  Router get router{
    //创建新路由
    var art = Router();
    //捕获/article/String 下所有请求
    art.get('/<articleId>', (Request request) async{
      var articleId = params(request, 'articleId');
      return Response.ok('文字ID:${articleId}');
    });

    //捕获/article/下所有请求并过滤掉已定义的路由
    art.all('/<ignored|.*>',(Request request){
      return Response.notFound('页面未发现');
    });
    return art;
  }
}
