//chapter3/example_11.dart
void main() {
  //返回一个函数 该函数的参数将与addBy相加
  Function makeAdder(num addBy) {
    return (num i) => addBy + i;
  }
  //生成加2的函数
  var add2 = makeAdder(2);
  //生成加4的函数
  var add4 = makeAdder(4);
  print(add2(3));
  print(add4(3));
}