//chapter6/example_18.dart
class Person{
  String name;
  int age;
  void say(String msg){
    print('Person：$msg');
  }
}
class Employee extends Person{
  num salary;
  //覆写父类say方法
  @override
  void say(String msg){
    print('Employee：$msg');
  }
}
main(){
  var e = Employee();
  e.say("hello");
}