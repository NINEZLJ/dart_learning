//chapter6/example_20.dart
class Person{
  final String firstName, lastName;
  Person(this.firstName, this.lastName);
  //覆写类的hashCode的getter方法
  @override
  int get hashCode {
    int result = 17;
    result = 37 * result + firstName.hashCode;
    result = 37 * result + lastName.hashCode;
    return result;
  }
  //覆写类的==操作符
  @override
  bool operator ==(dynamic other) {
    if (other is! Person) return false;
    Person person = other;
    return (person.firstName == firstName &&
        person.lastName == lastName);
  }
}

void main(){
  var p1 = Person('Bob', 'Smith');
  var p2 = Person('Bob', 'Smith');
  var p3 = 'not a person';
  //比较实例p1和p2的hashCode是否相等
  print(p1.hashCode == p2.hashCode);
  //比较实例p1和p2是否相等
  print(p1 == p2);
  print(p1 != p3);
}