//chapter5/example_09.dart
void main(){
  var collection = [0, 1, 2];
  //这里给forEach函数传入了一个匿名函数
  collection.forEach((i)=>print(i));
  //for-in形式的迭代
  for (var x in collection) {
    print(x);
  }
}