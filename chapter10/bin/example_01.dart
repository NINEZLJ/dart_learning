//chapter10/bin/example_01.dart
import 'dart:math';
import 'dart:async';
//同步函数 返回int类型的值
int getInt(){
  print('执行getInt方法');
  //创建随机对象实例
  Random rng =  Random();
  //返回0到100之间的随机数
  return rng.nextInt(100);
}
void main(){
  //通过Future类的构造函数创建Future
  //此处调用的getInt函数返回值是int类型
  Future<int> future = Future(getInt);
  //验证是否是Future<int>的实例
  print(Future(getInt));
}
