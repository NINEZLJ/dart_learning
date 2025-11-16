//chapter10/bin/example_04.dart
import 'dart:math';
import 'dart:async';
Future<int> getInt() async{
  print('执行getInt方法');
  Random rng =  Random();
  return rng.nextInt(100);
}
void main() async{
  //通过Future类的构造函数创建Future
  Future<int> future = getInt();
  try{
    //使用await等待异步调用完成 使其等同于同步代码
    var onValue=await future;
    print('异步操作成功，值为：$onValue');
  }on Exception catch(onError){
    print('异步操作失败：$onError');
  }finally{
    print('异步操作完成');
  }
}