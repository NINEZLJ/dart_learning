//chapter10/bin/example_03.dart
import 'dart:math';
import 'dart:async';
Future<int> getInt() async{
  print('执行getInt方法');
  Random rng =  Random();
  return rng.nextInt(100);
}
void main(){
  //通过Future类的构造函数创建Future
  Future<int> future = getInt();
  future.then((Object onValue){
    //异步调用成功
    print('异步操作成功，值为： $onValue');
  }).catchError((Object onError){
    //异步调用失败 用于捕获异常
    print('异步操作失败: $onError');
  }).whenComplete((){
    //异步调用完成时调用 与是否成功无关
    print('异步操作完成');
  });
}