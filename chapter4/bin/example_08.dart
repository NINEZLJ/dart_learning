//chapter4/example_08.dart
void main(){
  final value = 0x22;
  final bitmask = 0x0f;
  //按位与
  print((value & bitmask) == 0x02);
  //取反后按位与
  print((value & ~bitmask) == 0x20);
  //按位或
  print((value | bitmask) == 0x2f);
  //按位异或
  print((value ^ bitmask) == 0x2d);
  //按位左移
  print((value << 4) == 0x220);
  //按位右移
  print((value >> 4) == 0x02);
}