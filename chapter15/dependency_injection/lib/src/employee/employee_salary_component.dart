//chapter15/dependency-injection/lib/src/employee/employee_salary_component.dart
import 'dart:async';

import 'package:angular/angular.dart';
import 'package:angular_forms/angular_forms.dart';

import 'employee.dart';
import 'employee_salary_service.dart';

@Component(
  selector:'employee-salary',
  templateUrl: 'employee_salary_component.html',
  styleUrls: ['employee_salary_component.css'],
  directives: [coreDirectives,formDirectives],
  providers: [ClassProvider(EmployeeSalaryService)],
)
class EmployeeSalaryComponent{
  final EmployeeSalaryService _employeeSalaryService;
  String message = '';
  //注入服务EmployeeSalaryService
  EmployeeSalaryComponent(this._employeeSalaryService);
  //声明输入对象
  @Input()
  void set employee(Employee emp){
    _employeeSalaryService.employee = emp;
  }
  Employee get employee => _employeeSalaryService.employee;

  //保存数据
  Future<void> onSaved() async {
    await _employeeSalaryService.saveSalary();
    await flashMessage('已保存');
  }

  //取消更改，还原对象信息
  Future<void> onCanceled() async {
    _employeeSalaryService.restoreSalary();
    await flashMessage('已取消');
  }

  final _close = StreamController<Null>();
  //声明输出对象
  @Output()
  Stream<Null> get close => _close.stream;
  //关闭薪资分配表
  //因为只需要触发事件 不需要传递数据 因此向add传递null对象
  void onClose() => _close.add(null);

  //刷新消息
  void flashMessage(String msg) async {
    message = msg;
    await Future.delayed(Duration(milliseconds: 500));
    message = '';
  }
}