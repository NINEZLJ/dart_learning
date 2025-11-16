//chapter3/example_09.dart
void main() {
  //定义一个返回值类型为Function的函数
  Function perimeter(){
    var pi = 3.14;
    //return关键字后面跟着的是一个匿名函数
    return (num r) => 2*pi*r;
  }
  //将函数赋值给变量
  var per = perimeter();
  var r = 9;
  var l = per(r);
  print('圆的周长:$l');
}