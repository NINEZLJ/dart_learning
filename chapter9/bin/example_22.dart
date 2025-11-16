//chapter9/bin/example_22.dart
import 'dart:math';

void main(){
  //取最大或最小值的函数
  print(max(1,1000));
  print(min(1, -1000));

  //常量
  // 2.718281828459045
  print(e);
  // 3.141592653589793
  print(pi);
  // 1.4142135623730951
  print(sqrt2);

  //随机数
  var random1 = Random();
  //在0.0和1.0之间
  print(random1.nextDouble());
  //在0和9之间
  print(random1.nextInt(10));

  //随机布尔值
  var random2 = Random();
  //true或者false
  print(random2.nextBool());
}