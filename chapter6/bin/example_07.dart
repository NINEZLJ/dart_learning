//chapter6/example_07.dart
class Cube{
  final num l;
  final num w;
  final num h;
  final num volume;
  //声明方法时可以省略参数前面的数据类型
  Cube(l,w,h):l = l,w = w,h = h,volume = l*w*h;
}
main(){
  var c = Cube(2,3,6);
  print('长方体的体积为:${c.volume}');
}