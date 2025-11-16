//chapter6/example_23.dart
class Person {
  //在接口中,但仅对此库可见，因为它是私有的
  final _name;
  //不在接口中，因为它是构造函数
  Person(this._name);
  //在接口中
  String greet(String who) => '你好 $who. 我是$_name.';
}

//Person接口的一种实现
class Impostor implements Person {
  get _name => '';
  //提供自己的实现
  String greet(String who) => '你好 $who.';
}
//定义顶层方法
String greetBob(Person person) => person.greet('Bob');

void main() {
  print(greetBob(Person('Kathy')));
  print(greetBob(Impostor()));
}