//chapter3/example_02.dart
void main(){
  //定义带可选位置参数time和device的函数
  void message(String from,String content,[DateTime time,String device]){
    print('来自：$from,正文：$content');
    if(time != null){
      print('时间：$time');
    }
    if(device != null){
      print('发送设备：$device ');
    }
  }
  //调用函数不指定可选参数
  message('jobs','hello');
  //调用函数指定可选位置参数time
  message('jobs','hello',DateTime.now());
  //调用函数指定可选位置参数time和device
  message('jobs','hello',DateTime.now(),'phone');
}