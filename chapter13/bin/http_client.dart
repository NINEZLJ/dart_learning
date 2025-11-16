//chapter13/bin/http_client.dart
import 'dart:io';
import 'dart:convert';

//主机名  等价于localhost
String _host = InternetAddress.loopbackIPv6.host;

//json数据
Map jsonData = {
  'city': '上海',
  'area': '16800平方公里',
  'population': '1600万'
};

Future main() async{
  //创建HttpClient实例
  var client = HttpClient();

  //发出GET请求
  var reqGet = await client.get(_host,80,'?name=jobs');
  //调用close方法以在完成连接后获得HttpClientResponse对象
  await reqGet.close().then((response){
    //使用utf8.decoder转换数据 将List<int>转换为String
    //因为它们是流 所以可以通过监听获取转换后的数据
    response.transform(utf8.decoder).listen((contents) {
      //处理数据
      print(contents);
    });
  });

  //发出POST请求
  var reqPost = await client.post(_host,80,'')
    //指定内容类型为json
    ..headers.contentType = ContentType.json
    //写入数据
    ..write(jsonEncode(jsonData));
  await reqPost.close().then((response){
    response.transform(utf8.decoder).listen((contents) {
      print(contents);
    });
  });

  //发出DELETE请求
  var reqDelete = await client.delete(_host,80,'');
  await reqDelete.close().then((response){
    //判断请求是否成功
    if(response.statusCode != HttpStatus.ok){
      print('DELETE请求失败');
    }
    response.transform(utf8.decoder).listen((contents) {
      print(contents);
    });
  });
}