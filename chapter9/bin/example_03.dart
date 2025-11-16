//chapter9/example_03.dart
//导入内置库math dart:前缀代表内置库
import 'dart:math';

void main() {
  //Random是math库中的类
  var random = Random();
  //Random类中的方法nextInt(int max)有一个参数，用于指定能随机生成的最大整数
  var randomInt = random.nextInt(100);
  print("0-100的随机数：$randomInt");
}