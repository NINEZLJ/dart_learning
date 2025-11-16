//chapter9/bin/example_26.dart
import 'dart:io';

Future main() async{
  var config = File('config.txt');
  try {
    var contents = await config.readAsBytes();
    print('文件内容的字节长度为：${contents.length}');
  } catch (e) {
    print(e);
  }
}