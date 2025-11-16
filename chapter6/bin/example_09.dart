//chapter6/example_09.dart
class ImmutablePoint{
  static final ImmutablePoint origin = const ImmutablePoint(0,0);
  final num x,y;
  const ImmutablePoint(this.x,this.y);
}
main(){
  //使用构造函数创建编译时常量
  var p = const ImmutablePoint(2,2);
  print('p:(${p.x},${p.y})');
}