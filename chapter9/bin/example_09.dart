//chapter9/bin/example_09.dart
void main(){
  //64根据16进制转换为字符串
  print('64转换为16进制：${64.toRadixString(16)}');
  //64根据2进制转换为字符串
  print('64转换为2进制：${64.toRadixString(2)}');

  //解析8进制的字符串'64'解析为10进制的整数
  print('解析64根据2进制转换的字符串：${int.tryParse('64',radix:8)}');

  //将字符串解析为整数
  print(int.parse('42'));
  print(int.parse('0x42'));
  //将字符串解析为浮点数
  print(double.parse('0.50'));
}