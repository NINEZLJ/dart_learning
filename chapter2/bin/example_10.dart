//chapter2/example_10.dart
void main(){
  var list = [63, 70.9, 'abc', true, 'abc'];
//打印下标为2的元素，即集合中的第3个元素
  print('元素list[2]：${list[2]}');
//修改list[1]中的元素
  list[1] = false;
//打印修改后的list[1]元素
  print('元素list[1]：${list[1]}');
//向list添加元素
  list.add('new element');
  print('修改后的list：$list');
//向list下表1处插入元素
  list.insert(1, 'insert element');
  print('插入新元素后的list：$list');
//在list中查找元素，返回其第一次出现的下表
  print('abc在list中第一次出现的下标:${list.indexOf('abc')}');
//返回list下表从2到5之间的元素的集合
  print('list中下标2到5之间的元素:${list.sublist(2, 5)}');
//在list中查找元素，删除第一次出现abc的元素
  print('list中移除abc元素:${list.remove('abc')}');
//移除元素后的list
  print('移除元素后的list：$list');
//清除list中的元素
  list.clear();
}