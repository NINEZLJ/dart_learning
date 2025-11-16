//chapter6/example_10.dart
class ImmutablePoint{
  static final ImmutablePoint origin = const ImmutablePoint(0,0);
  final num x,y;
  const ImmutablePoint(this.x,this.y);
}
main(){
  var a = const ImmutablePoint(1,1);
  var b = const ImmutablePoint(1,1);
  //它们是同一个实例
  print(identical(a,b));
}