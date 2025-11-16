//chapter17/deadline_web/lib/src/routes.dart
import 'package:angular_router/angular_router.dart';

import 'plan/plan_list_component.template.dart' as plan_list_template;
import 'plan/plan_add_component.template.dart' as plan_add_template;
import 'plan/plan_edit_component.template.dart' as plan_edit_template;
import 'not_found_component.template.dart' as not_found_template;

import 'route_paths.dart';
export 'route_paths.dart';

class Routes{
  //计划列表的路由定义 连接添加计划的到组件
  static final plans = RouteDefinition(
    routePath: RoutePaths.plans,
    component: plan_list_template.PlanListComponentNgFactory,
  );
  //添加计划的路由定义
  static final add = RouteDefinition(
    routePath: RoutePaths.add,
    component: plan_add_template.PlanAddComponentNgFactory,
  );
  //编辑计划的路由定义
  static final edit = RouteDefinition(
    routePath: RoutePaths.edit,
    component: plan_edit_template.PlanEditComponentNgFactory,
  );

  static final all = <RouteDefinition>[
    plans,
    add,
    edit,
    //拦截首页并跳转到路由计划列表
    RouteDefinition.redirect(
      path: '',
      redirectTo: RoutePaths.plans.toUrl(),
    ),
    //拦截未知页
    RouteDefinition(
      path: '.*',
      component: not_found_template.NotFoundComponentNgFactory,
    ),
  ];
}