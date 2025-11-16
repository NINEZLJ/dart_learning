//chapter15/dependency-injection/lib/src/employee/employee.dart
class Employee{
  final int id;
  String name;
  num    salary;
  Employee(this.id,this.name,this.salary);
  //返回原对象的副本
  factory Employee.copy(Employee e) =>
  Employee(e.id,e.name,e.salary);
}