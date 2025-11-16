//chapter6/example_22.dart
//定义一个抽象类
abstract class Person{
  //定义实例属性
  String name;
  int age;
  //定义实例方法
  void say(String msg){
    print('Person：$msg');
  }
  //声明一个抽象方法
  void doSomething(String job);
}
//继承抽象类
class Employee extends Person{
  //在子类中提供抽象方法的具体实现
  void doSomething(String job){
    print('Employee $job');
  }
}
main(){
  var e = Employee();
  e.doSomething('打扫卫生');
}