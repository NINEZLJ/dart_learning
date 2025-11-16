//chapter13/bin/http_server.dart
import 'dart:io';
import 'dart:convert';

main()async{
  //创建HttpServer实例 并绑定主机地址和端口
  var server = await HttpServer.bind('localhost',80);
  //监听请求流
  server.listen((HttpRequest request)async{
    //缓存请求的内容类型contentType
    var contentType = request.headers.contentType;
    //根据请求方法名进入不同的处理代码块
    if(request.method == 'GET'){
      await handleGet(request);
    }else if(request.method == 'POST'
        && contentType?.mimeType == 'application/json'){
      await handlePost(request);
    }else{
      request.response.statusCode = HttpStatus.methodNotAllowed;
      request.response.write('${request.method}请求不被服务端支持！');
    }
    //关闭当前请求的响应对象
    await request.response.close();
  });
}
//处理GET请求的实现代码
void handleGet(HttpRequest request)async{
  //应用跨域请求配置
  addCorsHeaders(request.response);
  try{
    //处理GET请求
    //获取所有查询参数及值组成的Map对象
    //常在处理GET请求中使用
    var queryMap = request.uri.queryParameters;
    //获取指定参数名对应的值
    var name = queryMap['name'];
    //打印参数name的值
    if(name != null) print('参数name的值：$name');
    //响应GET请求
    request.response.statusCode= HttpStatus.ok;
    request.response.write('GET请求成功！');
  }catch(e){
    request.response.statusCode= HttpStatus.internalServerError;
    request.response.write('GET请求异常：$e');
  }
}
//处理POST请求的实现代码
void handlePost(HttpRequest request)async{
  //应用跨域请求配置
  addCorsHeaders(request.response);
  try{
    //处理POST请求
    //对请求解码
    var content = await utf8.decoder.bind(request).join();
    //将字符串解析为json数据
    var data = jsonDecode(content) as Map;
    //迭代json数据
    data.forEach((k,v){
      print('键：$k,值：$v');
    });
    //响应POST请求
    //使用级联操作符设置对象的多个值
    request.response
      ..statusCode= HttpStatus.ok
      ..write('POST请求成功！')
      ..write('这是新的一行');
  }catch(e){
    request.response.statusCode= HttpStatus.internalServerError;
    request.response.write('POST请求异常：$e');
  }
}

//跨域请求配置
void addCorsHeaders(HttpResponse response){
  //允许的源 即主机地址
  response.headers.add('Access-Control-Allow-Origin','*');
  //允许的方法
  response.headers.add('Access-Control-Allow-Methods',
      'GET,POST,OPTIONS');
  //允许的标头
  response.headers.add('Access-Control-Allow-Headers',
      'Origin,X-Requested-With,Content-Type,Accept');
}
