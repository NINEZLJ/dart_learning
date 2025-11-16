//chapter15/dependency-injection/lib/src/employee/employee_salary_service.dart
import 'employee.dart';
import 'employee_service.dart';

class EmployeeSalaryService{
  final EmployeeService _employeeService;
  Employee _currentEMP, _originalEMP;

  //注入应用程序范围内的单例EmployeeService
  EmployeeSalaryService(this._employeeService);

  //employee的setter方法
  void set employee(Employee emp) {
    //使用_originalEMP缓存原对象
    _originalEMP = emp;
    //拷贝原对象到_currentEMP
    _currentEMP = Employee.copy(emp);
  }

  //employee的getter方法 返回最新雇员信息
  Employee get employee => _currentEMP;

  //恢复薪资信息
  void restoreSalary(){
    //恢复原对象
    employee = _originalEMP;
  }

  //保存薪资信息
  void saveSalary(){
    //修改单例EmployeeService中的数据
    _employeeService.saveSalary(_currentEMP);
  }
}