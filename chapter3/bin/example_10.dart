//chapter3/example_10.dart
//定义一个顶层变量
String topLevel = 'top variable';
void main() {
  //mian函数中定义变量
  var insideMain = 'insideMain variable';
  void myFunction() {
    //myFunction函数中定义变量
    var insideFunction = 'insideFunction variable';
    void nestedFunction() {
      //嵌套函数中定义变量
      var insideNestedFunction = 'insideNestedFunction variable';
      print('$topLevel');
      print('$insideMain');
      print('$insideFunction');
      print('$insideNestedFunction');
    }
  }
}