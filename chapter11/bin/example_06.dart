//chapter11/bin/example_06.dart
import 'dart:isolate';
import 'package:stream_channel/isolate_channel.dart';

void elIsolate(SendPort sPort) {
  print("新isolate被创建");
  IsolateChannel channel = IsolateChannel.connectSend(sPort);
  //监听根Isolate发送过来的消息
  channel.stream.listen((data) {
    print('新Isolate收到消息: $data');
  });
  //向根Isolate发送消息
  channel.sink.add("hi");
}
void main() async {
  ReceivePort rPort =  ReceivePort();
  IsolateChannel channel = IsolateChannel.connectReceive(rPort);
//监听新Isolate发送过来的消息
  channel.stream.listen((data) {
    print('根Isolate收到消息: $data');
    //向新Isolate发送消息
    channel.sink.add('How are you');
  });

  await Isolate.spawn(elIsolate, rPort.sendPort);
}