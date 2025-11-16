//chapter10/bin/example_07.dart
Stream<int> getStream(int number) async*{
  print('异步生成器开始执行');
  int k = 0;
  while (k < number) yield k++;
  print('异步生成器执行结束');
}
void main() {
  //创建stream
  Stream<int> stream = getStream(10);
  //监听stream
  stream.listen((int value) {
    print('异步生成器生成的值: $value');
  });
}