//chapter4/example_02.dart
void main(){
  var  a = 10;
  var  b = 20;
  var  c = 30;
  var  d = 40;
  var  e,f,g,h;
  //a先自加再赋值给e
  e = ++a;
  print('e:$e a:$a');
  //b先赋值给f再自加
  f = b++;
  print('f:$f b:$b');
  //c先自减再赋值给g
  g = --c;
  print('g:$g c:$c');
  //d先赋值给h再自减
  h = d--;
  print('h:$h d:$d');
}