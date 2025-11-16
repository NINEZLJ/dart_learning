//chapter10/bin/example_08.dart
Iterable<int> getNumbersRecursive(int number) sync* {
  print('生成 $number开始');
  if (number > 0) {
    yield* getNumbersRecursive(number - 1);
  }
  yield number;
  print('生成 $number结束');
}
void main() {
  print('创建iterator');
  Iterable<int> numbers = getNumbersRecursive(3);
  print('开始迭代');
  for (int val in numbers) {
    print('$val');
  }
  print('main函数结束');
}