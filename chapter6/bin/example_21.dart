//chapter6/example_21.dart
class A{
  //覆写noSuchMethod方法
  //否则当尝试调用一个不存在的成员时将抛出异常NoSuchMethodError
  @override
  noSuchMethod(Invocation invocation){
     print('你尝试使用一个不存在的成员:${invocation.memberName}');
  }
}
void main(){
  //这里必需使用dynamic
  dynamic a = A();
  //调用类不存在的成员
  a.w;
}