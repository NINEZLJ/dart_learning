//chapter3/example_14.dart
void main() {
  //定义没有提供返回值类型的函数
  foo(){
    //函数体未提供return语句
    var a;
  }
  //判断函数foo的返回值是否为null
  print(foo() == null);
}