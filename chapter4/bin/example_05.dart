//chapter4/example_05.dart
void main(){
  //为变量a赋值
  var a = 12;
  print('a：$a');
  var b1=10,b2;
  //b1已有初始值所以将保持原值
  b1??=13;
  //b2没有初始值所以将被赋值
  b2??=13;
  print('b1：$b1, b2：$b2');
}