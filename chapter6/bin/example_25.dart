//chapter6/example_25.dart
//用on关键字指定使用此mixin类的父类约束Bird
//Bird类同时是此mixin类的父类
mixin Fly on Bird{
  bool canFly = true;
  void flying(){
    if(canFly)
      print('飞行中');
  }
}
//此mixin类的使用没有任何限制
mixin Walk{
  bool canWalk = true;
  void walking(){
    if(canWalk)
      print('行走中');
  }
}
//定义Bird类
class Bird{
}
//让Dove类继承Bird类 使得Dove类可以使用mixin类Fly
class Dove extends Bird with Fly,Walk{
}
void main() {
  var d = Dove();
  d.flying();
}

