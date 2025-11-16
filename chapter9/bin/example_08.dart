//chapter9/bin/example_08.dart
void main(){
  //查看符号
  print('4的符号：${4.sign}');
  print('-3的符号：${(-3).sign}');

  //查看存储所需长度
  // 00000100
  print('存储4所需的位数：${4.bitLength}');
  // 00000001
  print('存储1所需的位数：${1.bitLength}');
  // 11111111
  print('存储-1所需的位数：${(-1).bitLength+1}');
  // 11111100
  print('存储-4所需的位数：${(-4).bitLength+1}');

  //判断奇偶
  print('4是偶数吗：${4.isEven}');
  print('3是奇数吗：${3.isOdd}');
}