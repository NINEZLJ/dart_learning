//chapter9/bin/main.dart
//使用package:前缀导入本项目lib目录下的库
import 'package:chapter9/chapter9.dart' as chapter9;
//使用相对路径导入当前目录下的文件
import 'example_01.dart';
void main(List<String> arguments) {
  print('Hello world: ${chapter9.calculate()}!');
}
