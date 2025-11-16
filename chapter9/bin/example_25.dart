//chapter9/bin/example_25.dart
import 'dart:io';
Future main() async{
  var config = File('config.txt');
  var contents;
  // 将整个文件的内容放在单个字符串中
  contents = await config.readAsString();
  print('文件内容的字符长度：${contents.length}');
  // 将文件内容以行作为分割，拆分成多个字符串
  contents = await config.readAsLines();
  print('文件内容的行数${contents.length}');
}
