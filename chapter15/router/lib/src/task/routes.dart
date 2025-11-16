//chapter15/router/lib/src/task/routes.dart
import 'package:angular_router/angular_router.dart';

import 'task_component.template.dart' as task_template;
import 'task_home_component.template.dart' as task_home_template;
import 'route_paths.dart';
export 'route_paths.dart';

class Routes{
  //导航到子路由下TaskHomeComponent组件的路由定义
  //并设置为子路由下的默认路由
  static final home = RouteDefinition(
    routePath: RoutePaths.home,
    component: task_home_template.TaskHomeComponentNgFactory,
    useAsDefault: true,
  );
  //导航到子路由下TaskComponent组件的路由定义
  static final task = RouteDefinition(
    routePath: RoutePaths.task,
    component: task_template.TaskComponentNgFactory,
  );
  //引用所有已定义路由
  static final all = <RouteDefinition>[
    home,
    task,
  ];
}