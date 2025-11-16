//chapter11/bin/example_04.dart
import 'dart:isolate';

void newIsolate(SendPort sendPort) {
  print('新Isolate被创建并带有消息: $sendPort');
  for(int progress=0; progress<500 ;progress++){
    print('新Isolate任务进度: $progress');
  }
  sendPort.send("任务完成");
  print('新Isolate任务完成');
}

void main() async{
  ReceivePort receivePort= ReceivePort();
  print('创建新Isolate');
  Isolate isolate=await Isolate.spawn(newIsolate,receivePort.sendPort);
  print('新Isolate被创建，main Isolate开始执行自己的任务');
  for(int progress=0;progress<500;progress++){
    print('Main Isolate 任务进度 : $progress');
  }

  receivePort.listen((dynamic receivedData) {
    print('数据来源于新isolate : $receivedData');

    //有条件的关闭新Isolate
    if(receivedData is String && receivedData.toString().contains('任务完成')){
      //关闭新Isolate
      isolate.kill(priority: Isolate.immediate);
      isolate=null;
    }
  });
}