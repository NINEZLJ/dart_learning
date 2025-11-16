//chapter15/router/lib/src/employee/employee_component.dart
import 'package:angular/angular.dart';
import 'package:angular_router/angular_router.dart';

import '../route_paths.dart';
import 'employee.dart';
import 'employee_service.dart';

@Component(
  selector: 'employee',
  templateUrl: 'employee_component.html',
  styleUrls: ['employee_component.css'],
  directives: [coreDirectives],
  providers: [ClassProvider(EmployeeService)],
)
//实现OnActivate接口
class EmployeeComponent implements OnActivate {
  final EmployeeService _employeeService;
  final Router _router;
  Employee emp;
  //注入服务EmployeeService和路由器Router
  EmployeeComponent(this._employeeService,this._router);

  //实现路由器的生命周期挂钩函数onActivate
  @override
  void onActivate(_, RouterState current){
    //解析当前路由中参数id的值
    var id = getId(current.parameters);
    //如果id值存在，则获取对应id的雇员信息
    if (id != null) emp = _employeeService.getById(id);
  }

  //导航到雇员列表
  Future<NavigationResult> goBack(){
    //使用路由器对象导航到指定路由
    _router.navigate(RoutePaths.employees.toUrl(),NavigationParams(queryParameters: {idParam:'${emp.id}'}));
  }
}