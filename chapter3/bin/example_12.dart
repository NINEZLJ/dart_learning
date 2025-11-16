//chapter3/example_12.dart
//定义顶层函数
void foo(){}

//定义一个类
class A {
  // 定义静态方法
  static void bar(){}
  // 定义实例方法
  void baz(){}
}

void main() {
  var x;
  x = foo;
  //比较顶层函数是否相等
  print(foo == x);

  //比较静态方法是否相等
  x = A.bar;
  print(A.bar == x);

  //A的实例#1
  var v = A();
  //A的实例#2
  var w = A();
  var y = w;
  x = w.baz;
  //这两个闭包引用了相同的实例对象，因此它们相等
  print(y.baz == x);
  //这两个闭包引用了不同的实例对象，因此它们不相等
  print(v.baz != w.baz);
}