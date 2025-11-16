//chapter4/example_09.dart
void main(){
  bool  isPublic = true;
  //三元条件表达式
  print('${isPublic ? 'public' : 'private'}');
  var  x,y=10,z=20;
  //二元条件表达式
  print('${x ?? y}');
  print('${y ?? z}');
}