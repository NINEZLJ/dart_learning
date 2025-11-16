//chapter17/deadline_web/lib/src/route_paths.dart
import 'package:angular_router/angular_router.dart';

class RoutePaths{
  //添加计划的路由路径
  static final add = RoutePath(path: 'plan/add');
  //编辑计划的路由路径
  static final edit = RoutePath(path: 'plan/edit/:id');
  //计划列表的路由路径
  static final plans = RoutePath(path: 'plans');
}