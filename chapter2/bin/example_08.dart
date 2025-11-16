//chapter2/example_08.dart
void main(){
  bool isEmpty = true;
  bool isNull = false;

//下列代码将发生编译时错误
//使用字符串为bool变量赋值
//  bool isEmpty = 'AA';
//使用数字为bool变量赋值
//  bool isNull = 1;

//检查是否为空字符串
  var  name= '';
  print(name.isEmpty);

//检查是否小于等于零
  var  topPoint = 0;
  print(topPoint <= 0);

//检查是否为null
  var  label;
  print(label == null);

//检查是否为NaN
  var  y= 0/0;
  print(y.isNaN);
}