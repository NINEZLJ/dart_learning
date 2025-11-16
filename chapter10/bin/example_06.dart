//chapter10/bin/example_06.dart
Iterable<int> getNumbers(int number) sync*{
  print('生成器开始执行');
  int k = 0;
  while (k < number) yield k++;
  print('生成器执行结束');
}
void main() {
  print('创建iterator');
  Iterable<int> numbers = getNumbers(10);
  print('开始迭代');
  for (int val in numbers) {
    print('$val');
  }
}