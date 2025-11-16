//chapter6/example_26.dart
//定义枚举类
enum Color{
  //枚举值列表
  red,
  green,
  blue
}
void main(){
  //打印枚举值在枚举类中的索引
  print(Color.red.index);
  print(Color.green.index);
  print(Color.blue.index)
}

