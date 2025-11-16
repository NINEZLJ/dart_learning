//chapter3/example_01.dart
main(){
  //以下定义了一个包含必选参数和可选命名参数的一个函数
  void  message(String from, String content, {DateTime time, String device}) {
    //调用该函数必须提供参数from和content
    //因此无需做任何判断即可直接打印这两个参数
    print('来自：$from,正文：$content');
    //如果参数time不为空 则打印time
    if (time != null) {
      print('时间：$time');
    }
    //如果参数device不为空 则打印device
    if (device != null) {
      print('发送设备：$device');
    }
  }
  //调用message函数且提供两个必选参数
  message('jobs', 'hello');
  //调用message函数且提供可选参数time
  message('jobs', 'hello', time: DateTime.now());
  //调用message函数且提供可选参数time和device
  message('jobs', 'hello', time: DateTime.now(), device: 'phone');
}
