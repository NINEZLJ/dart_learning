//chapter12/bin/example_05.dart
//定义类型别名
typedef Compare = int Function(Object a, Object b);
class SortedCollection {
  Compare compare;
  SortedCollection(this.compare);
}
int sort(Object a, Object b) => 0;

void main() {
  SortedCollection coll = SortedCollection(sort);
  print(coll.compare is Function);
  //判断是不是Compare类型
  print(coll.compare is Compare);
}