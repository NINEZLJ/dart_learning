//chapter3/example_03.dart
main(){
  //为可选命名参数device提供默认值
  void message(String from,String content,{DateTime time,String device='phone'}){
    print('来自：$from,正文：$content');
    if(time != null){
      print('时间：$time');
    }
    //参数device始终会被打印
    if(device != null){
      print('发送设备：$device');
    }
  }
  //调用函数不指定可选参数
  message('jobs','hello');
  //调用函数且指定可选命名参数time
  message('jobs','hello',time: DateTime.now());
  //调用函数且指定可选命名参数time和device
  message('jobs','hello',time: DateTime.now(),device: 'pc');
}