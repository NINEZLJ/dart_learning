//chapter13/bin/shelf_router_generator.dart
import 'dart:async' show Future;
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

//由pub run build_runner build生成的文件
part 'shelf_router_generator.g.dart';

main() async{
  final service = App();
  //通过Pipeline对象组合中间件和单个处理程序
  var handler = Pipeline()
      .addMiddleware(logRequests())
      .addHandler(service.handler);
  //通过shelf_io.serve方法启动一个HttpServer
  var server = await io.serve(handler, 'localhost', 1024);
  print('Serving at http://${server.address.host}:${server.port}');
}

class App{
  @Route.get('/users/<userName>/whoami')
  Future<Response> _users(Request request) async{
    var userName = params(request, 'userName');
    return Response.ok('You are ${userName}');
  }

  @Route.get('/users/<userName>/<userId>')
  Future<Response> _usersId(Request request, String userName,String userId) async {
    return Response.ok('Hello ${userName},${userId}');
  }

  @Route.get('/users/<userName>/messages/<msgId|[0-9]+>')
  Future<Response> _msgId(Request request) async {
    var userName = params(request, 'userName');
    var msgId = int.parse(params(request, 'msgId'));
    return Response.ok('userName:${userName},msgId:${msgId}');
  }

  @Route.mount('/article/')
  Router get _art => Art().router;

  @Route.all('/<ignored|.*>')
  Future<Response> _notFound(Request request) async{
    return Response.notFound('Page not found');
  }
  //生成的_$AppRouter函数可用于获取此对象的handler
  Handler get handler => _$AppRouter(this).handler;
}

class Art{
  @Route.get('/<articleId>')
  Future<Response> _articleId(Request request) async {
    var articleId = params(request, 'articleId');
    return Response.ok('article ID:${articleId}');
  }
  @Route.all('/<ignored|.*>')
  Future<Response> _notFound(Request request)async => Response.notFound('null');
  //生成的_$ArtRouter函数 用于公开此对象的Router
  Router get router => _$ArtRouter(this);
}
