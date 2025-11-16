//chapter15/dependency-injection/lib/src/employee/employee_list_component.dart
import 'package:angular/angular.dart';

import 'employee.dart';
import 'employee_service.dart';
import 'employee_salary_component.dart';

@Component(
  selector:'employee-list',
  templateUrl: 'employee_list_component.html',
  directives: [coreDirectives,EmployeeSalaryComponent],
  providers: [ClassProvider(EmployeeService)],
)
class EmployeeListComponent{
  final EmployeeService _employeeService;
  List<Employee> emps;
  //注入服务EmployeeService
  EmployeeListComponent(this._employeeService){
    emps =  _employeeService.getAll();
  }
  //存储当前处于编辑状态的雇员列表
  final List<Employee> selectedEmployees = [];

  //通过将单个雇员添加到selectedEmployees列表以显示相关薪资分配表
  void showSalary(Employee emp){
    //判断selectedEmployees列表是否已存在该雇员
    if(!selectedEmployees.any((e)=> e.id == emp.id)){
      selectedEmployees.add(emp);
    }
  }
  //通过移除selectedEmployees列表中的相应元素关闭薪资分配表
  void closeSalary(int index){
    selectedEmployees.removeAt(index);
  }
}