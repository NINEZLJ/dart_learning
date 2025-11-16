import 'dart:io';
import 'dart:convert';

Future main() async{
  //创建HttpClient实例
  var client = HttpClient();
  //发出GET请求
  var reqGet = await client.put('localhost',1024,'/dl/50/1');
  //调用close方法以在完成连接后获得HttpClientResponse对象
  await reqGet.close().then((response){
    //使用utf8.decoder转换数据 将List<int>转换为String
    //因为它们是流 所以可以通过监听获取转换后的数据
    response.transform(utf8.decoder).listen((contents){
      //处理数据
      print(contents);
    });
  });

  DateTime dateTime;
  print(dateTime?.toIso8601String());
}