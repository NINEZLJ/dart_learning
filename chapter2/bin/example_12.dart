//chapter2/example_12.dart
void main(){
  var set = {'abc',1,true};
  //打印原set集合
  print('原set集合：$set');
  //添加元素到set集合
  set.add(99);
  print('添加元素后的set集合：$set');
  //移除set集合中的元素
  set.remove(true);
  print('移除元素后的set集合：$set');
  //清除set集合中的所有元素
  set.clear();
}