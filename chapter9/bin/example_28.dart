//chapter9/bin/example_28.dart
import 'dart:io';
void main()async{
  var logFile = File('log.txt');
  var sink = logFile.openWrite();
  sink.write('文件访问时间 ${DateTime.now()}\n');
  await sink.flush();
  await sink.close();
}