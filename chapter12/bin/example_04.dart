//chapter12/bin/example_04.dart
class SortedCollection{
  Function compare;

  SortedCollection(int f(Object a, Object b)) {
    compare = f;
  }
}
int sort(Object a, Object b) => 0;
void main(){
  SortedCollection coll = SortedCollection(sort);
  //我们知道compare是一个函数
  //但是它的函数类型是声明呢
  print(coll.compare is Function);
}