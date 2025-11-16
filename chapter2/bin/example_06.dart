//chapter2/example_06.dart
void main(){
  //定义int型数字
  int  i = 1;
  var  j = 332131;
  num  k = 1;
  print('k的运行时类型：${k.runtimeType}');
  //定义double型数字
  double  pi = 3.14;
  var  r = 6.7;
  num  w = 1.2;
  print('w的运行时类型：${w.runtimeType}');
  //等同于double  l = 3.0;
  double  l = 3;
  print('l：$l');
}