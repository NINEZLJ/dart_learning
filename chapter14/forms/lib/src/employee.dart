//chapter14/forms/lib/src/employee.dart
class Employee{
  int id,age;
  String name,department;
  Employee(this.id,this.name,this.age,this.department);
  //覆写toString方法
  String toString(){
    return '$id: $name ($age) 部门：$department';
  }
}