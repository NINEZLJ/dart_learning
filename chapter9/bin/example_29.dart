//chapter9/bin/example_29.dart
import 'dart:io';
Future main() async {
  //当前项目的根目录
  var dir = Directory('');
  try {
    var dirList = dir.list();
    await for (FileSystemEntity f in dirList) {
      if (f is File) {
        print('发现文件 ${f.path}');
      } else if (f is Directory) {
        print('发现目录${f.path}');
      }
    }
  } catch (e) {
    print(e.toString());
  }
}