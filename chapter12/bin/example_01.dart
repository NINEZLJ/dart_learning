//chapter12/bin/example_01.dart
//声明类
class WannabeFunction{
  //实现call方法
  String call(String a, String b, String c) => '$a $b $c!';
}
main(){
  //创建类的实例
  var wf = WannabeFunction();
  //像方法一样调用类
  var out = wf('Hi', 'there,', 'gang');
  print(out);
}