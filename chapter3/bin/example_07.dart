//chapter3/example_07.dart
void main() {
  void printElement(int element) {
    print(element);
  }
  //将函数printElement赋值给变量show
  var show = printElement;
  //像执行函数一样使用变量show
  show(1);
}