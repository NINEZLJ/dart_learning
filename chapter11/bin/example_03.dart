//chapter11/bin/example_03.dart
import 'dart:io';
import 'dart:isolate';

void newIsolate(String arg) {
  print('新Isolate被创建并带有消息: $arg');
  for(int progress=0; progress<500 ;progress++){
    print('新Isolate任务进度: $progress');
  }
  print('新Isolate任务完成');
}

void main() async{
  print('创建新Isolate');
  Isolate isolate=await Isolate.spawn(newIsolate, '执行耗时任务');
  print('新Isolate被创建，main Isolate开始执行自己的任务');
  for(int progress=0;progress<500;progress++){
    print('Main Isolate 任务进度 : $progress');
  }
  //stdin允许在命令行中同步或异步读取输入流
  //stdin.first表示在收到输入流中的第一个元素后，停止监听此流，继续执行后续代码
  await stdin.first;
  //关闭新Isolate
  isolate.kill(priority: Isolate.immediate);
  isolate=null;
  print('新Isolate关闭');
}