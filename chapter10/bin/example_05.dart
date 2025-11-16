//chapter10/bin/example_05.dart
import 'dart:async';
//用于返回stream对象 stream又称为流
Stream<int> createStream(Duration interval,int maxCount){
  //定义流控制器
  StreamController<int> controller;
  //定义定时器
  Timer timer;
  //计数变量
  int counter = 0;

  void tick(_){
    counter++;
    //将counter的值作为事件发送给stream
    controller.add(counter);
    //判断计数变量是否达到最大值
    if (counter == maxCount) {
      //终止计时器
      timer.cancel();
      //关闭stream并通知监听器
      controller.close();
    }
  }
  //启动计时器
  void startTimer(){
    print('createStream开始执行');
    //interval是调用tick函数的时间间隔
    timer = Timer.periodic(interval,tick);
  }
  //终止计时器
  void stopTimer(){
    if (timer != null){
      timer.cancel();
      timer = null;
    }
    print('createStream结束执行');
  }
  //创建流控制器
  controller = StreamController<int>(
      onListen: startTimer,
      onPause: stopTimer,
      onResume: startTimer,
      onCancel: stopTimer);
  //返回流
  return controller.stream;
}
void main() async{
  //接收返回的stream对象
  //时间间隔为1秒 最大值为10
  Stream<int> stream= createStream(const Duration(seconds:1),10);
  //监听stream
  stream.listen((int value) {
    print('来自createStream的值：$value');
  });
}