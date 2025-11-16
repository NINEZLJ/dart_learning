//chapter2/example_09.dart
void main(){
  var list = [63, 70.9, 'abc', true];
//打印第一个元素
  print('第一个元素：${list.first}');
//打印最后一个元素
  print('最后一个元素：${list.last}');
//打印集合的长度
  print('list集合的长度：${list.length}');
//打印运行时类型
  print('运行时类型：${list.runtimeType}');
//打印迭代器的类型
  print('迭代器的类型：${list.iterator.runtimeType}');
}

