//chapter11/bin/example_05.dart
import 'dart:isolate';

void newIsolate(SendPort sendPortOfMainIsolate) {
  ReceivePort receivePort=ReceivePort();
  print('新Isolate被创建并带有消息: $sendPortOfMainIsolate');
  //监听Main Isolate发送的消息
  receivePort.listen((dynamic receivedData) {
    print('新Isolate任务命令: $receivedData');
    sendPortOfMainIsolate.send(receivedData);
  });
  //将新Isolate的sendPort发送到Main Isolate，使其可以发送消息到此新Isolate
  sendPortOfMainIsolate.send(receivePort.sendPort);
}

void main() async{
  ReceivePort receivePort= ReceivePort();
  print('创建新Isolate');
  Isolate isolate=await Isolate.spawn(newIsolate,receivePort.sendPort);
  print('新Isolate被创建，main Isolate开始执行自己的任务');
  for(int progress=0;progress<100;progress++){
    print('Main Isolate 任务进度 : $progress');
  }
  //监听新Isolate发送的消息
  receivePort.listen((dynamic receivedData) {
    print('数据来源于新isolate : $receivedData');
    if (receivedData is SendPort) {
      SendPort sendPortOfNewIsolate = receivedData;
      for(int commond=0;commond<50;commond++){
        print('Main Isolate命令: $commond');
        sendPortOfNewIsolate.send(commond);
      }
    }else{
      print('数据源于新isolate, 命令 : $receivedData');
    }
  });
}