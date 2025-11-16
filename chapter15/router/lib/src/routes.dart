//chapter15/router/lib/src/routes.dart
import 'package:angular_router/angular_router.dart';

import 'employee/employee_list_component.template.dart' as employee_list_template;
import 'task/task_list_component.template.dart' as task_list_template;
import 'not_found_component.template.dart' as not_found_template;
import 'employee/employee_component.template.dart' as employee_template;
import 'route_paths.dart';
export 'route_paths.dart';

class Routes{
  static final tasks = RouteDefinition(
    routePath: RoutePaths.tasks,
    component: task_list_template.TaskListComponentNgFactory,
  );

  static final employees = RouteDefinition(
    routePath: RoutePaths.employees,
    component: employee_list_template.EmployeeListComponentNgFactory,
  );

  static final employee = RouteDefinition(
    routePath: RoutePaths.employee,
    component: employee_template.EmployeeComponentNgFactory,
  );

  static final all = <RouteDefinition>[
    tasks,
    employees,
    employee,
    //跳转路由
    RouteDefinition.redirect(
      path: '',
      redirectTo: RoutePaths.employees.toUrl(),
    ),
    RouteDefinition(
      path: '.+',
      component: not_found_template.NotFoundComponentNgFactory,
    )
  ];
}
