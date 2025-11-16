//chapter12/bin/example_07.dart
class Television {
  ///弃用:使用[turnOn]代替
  @deprecated
  void activate() {
    turnOn();
  }
  ///打开电视电源
  void turnOn() {
    //实现细节
  }
}