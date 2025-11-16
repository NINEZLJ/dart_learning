//chapter7/example_08.dart
//实现Exception接口来自定义异常
class MyException implements Exception{
  //接收消息的变量
  final String msg;
  //常量构造函数
  const MyException([this.msg]);
  //覆写toString方法
  @override
  String toString() => msg ?? 'MyException';
}
void main(){
  //抛出自定义异常
  throw MyException('自定义异常');
}