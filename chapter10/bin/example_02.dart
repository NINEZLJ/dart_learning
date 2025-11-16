//chapter10/bin/example_02.dart
import 'dart:math';
import 'dart:async';
//向函数添加async标记以表明是异步函数
//返回值使用Future包装并提供泛型参数int
Future<int> getInt() async{
  print('执行getInt方法');
  Random rng =  Random();
  return rng.nextInt(100);
}
void main(){
  //getInt方法的返回值就是Future<int>类型
  Future<int> future = getInt();
  //验证是否是Future<int>类型
  print(getInt());
}