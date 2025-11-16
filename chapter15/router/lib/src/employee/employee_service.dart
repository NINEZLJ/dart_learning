import 'employee.dart';
class EmployeeService{
  var emps = [
    Employee(5, 'Magneta',9971),
    Employee(6, 'RubberMan',4533),
    Employee(7, 'Dynama',6720),
    Employee(8, 'Dr IQ',4907),
    Employee(9, 'Magma',5278),
    Employee(10, 'Tornado',7800)
  ];
  List<Employee> getAll(){
    return emps;
  }
  Employee getById(int id){
    return emps.firstWhere((emp)=> emp.id == id);
  }
}