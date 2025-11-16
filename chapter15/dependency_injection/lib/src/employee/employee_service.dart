//chapter15/dependency-injection/lib/src/employee/employee_service.dart
import 'package:angular/angular.dart';
import 'employee.dart';
@Injectable()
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
  //保存匹配雇员的薪资信息
  void saveSalary(Employee emp){
    //判断emps列表是否包含传入的对象
    //如果包含就返回该对象，否则返回空
    var employee =  emps.firstWhere((e){
      return e.id == emp.id;
    },orElse: ()=> null);

   if(employee != null ){
     //修改对应雇员的薪资
     employee.salary = emp.salary;
   }
  }
}