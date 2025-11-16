//chapter15/router/lib/src/employee/employee_list_component.dart
import 'package:angular/angular.dart';
import 'package:angular_router/angular_router.dart';

import '../route_paths.dart';
import 'employee_service.dart';
import 'employee.dart';

@Component(
  selector: 'employee-list',
  templateUrl: 'employee_list_component.html',
  styleUrls: ['employee_list_component.css'],
  directives: [coreDirectives],
  providers: [ClassProvider(EmployeeService)],
)
class EmployeeListComponent{
  final EmployeeService _employeeService;
  final Router _router;
  List<Employee> emps;
  EmployeeListComponent(this._employeeService,this._router){
    //初始化雇员列表emps
    emps =  _employeeService.getAll();
  }

  //根据指定id构建导航到雇员信息页的路由
  String _empUrl(int id) =>
      RoutePaths.employee.toUrl(parameters: {idParam: '$id'});

  //导航到指定路由
  Future<NavigationResult> _gotoDetail(int id) =>
    _router.navigate(_empUrl(id));

  //响应雇员列表条目的单击事件
  void onSelect(Employee emp) {
    _gotoDetail(emp.id);
  }
}
