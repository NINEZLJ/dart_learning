//chapter3/example_06.dart
void main(){
  //定义一个带有int类型参数的函数
  void printElement(int element) {
    //打印传入的参数值
    print(element);
  }
  //定义一个List类型的对象并赋初值
  var list = [1, 2, 3];
  //将printElement函数作为参数传递给List对象的forEach函数
  //forEach函数会按迭代顺序将函数printElement应用于list集合的每个元素
  list.forEach(printElement);
}