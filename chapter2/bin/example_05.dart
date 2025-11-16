//chapter2/example_05.dart
void main(){
  //创建常量
  const  pi = 3.14;
  const  r = 6;
  //常量的表达式可由其它常量组成
  const  l = 2*pi*r;
  //const也可用来创建常量值
  var  ls = const [];
  //变量不由final或const修饰，因此可以修改值
  ls = [1,2,3];
}
