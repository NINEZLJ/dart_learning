//chapter6/example_27.dart
//定义枚举类
enum Color{
  //枚举值列表
  red,
  green,
  blue
}
void main(){
  //打印枚举类中的所有枚举值
  print(Color.values);
  //为变量赋值一个枚举值
  var aColor = Color.blue;
  //swirch语句是枚举常见的使用场景
  switch (aColor) {
    case Color.red:
      print('红色');
      break;
    case Color.green:
      print('绿色');
      break;
    default:
      print('蓝色');
  }
}