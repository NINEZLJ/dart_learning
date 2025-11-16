//chapter11/bin/example_01.dart
import 'dart:async';
main(){
  print('main方法 #1');
  scheduleMicrotask(() => print('微任务 #1'));

  Future.delayed(Duration(seconds:1),
          () => print('future发起的事件 #1 (delayed)'));
  Future(() => print('future发起的事件 #2'));
  Future(() => print('future发起的事件 #3'));

  scheduleMicrotask(() => print('微任务 #2 '));
  print('main方法 #2');
}