//chapter9/bin/example_27.dart
import 'dart:io';
import 'dart:convert';

Future main() async{
  var config = File('config.txt');
  // ignore: omit_local_variable_types
  Stream<List<int>> inputStream = config.openRead();

  var lines =
  utf8.decoder.bind(inputStream).transform(LineSplitter());
  try {
    await for (var line in lines) {
      print('从流中获取的字符长度：${line.length}');
    }
    print('文件关闭');
  } catch (e) {
    print(e);
  }
}