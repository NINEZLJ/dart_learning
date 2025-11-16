//chapter11/bin/example_02.dart
import 'dart:async';
main() {
  print('main #1');
  scheduleMicrotask(() => print('微任务 #1'));

  Future.delayed(Duration(seconds:1),
          () => print('事件 #1 (延迟)'));

  Future(() => print('事件 #2 '))
      .then((_) => print('事件 #2a'))
      .then((_) {
    print('事件 #2b');
    scheduleMicrotask(() => print('微任务 #0 来自 事件 #2b'));
  }).then((_) => print('事件 #2c'));

  scheduleMicrotask(() => print('微任务 #2'));

  Future(() => print('事件 #3'))
      .then((_) => Future(
          () => print('事件 #3a 新的Future')))
      .then((_) => print('事件 #3b'));

  Future(() => print('事件 #4'));
  scheduleMicrotask(() => print('微任务 #3'));
  print('main #2');
}