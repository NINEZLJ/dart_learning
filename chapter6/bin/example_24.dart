//chapter6/example_24.dart
mixin Fly{
  bool canFly = true;
  void flying(){
    if(canFly)
      print('飞行中');
  }
}
mixin Walk{
  bool canWalk = true;
  void walking(){
    if(canWalk)
      print('行走中');
  }
}
//使用mixins
class Dove with Fly,Walk{
}
void main(){
  var d = Dove();
  //使用从mixin类Fly获得的方法
  d.flying();
  //使用从mixin类Walk获得的方法
  d.walking();
}