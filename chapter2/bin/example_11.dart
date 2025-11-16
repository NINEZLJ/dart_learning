//chapter2/example_11.dart
void main(){
  var set = {'abc',1,true};
  //打印set集合的长度
  print('set集合的长度：${set.length}');
  //打印迭代器的类型
  print(set.iterator.runtimeType);
  //判断set集合是否为空
  print('set是否为空：${set.isEmpty}');
}