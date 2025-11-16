//chapter15/router/lib/src/task/route_paths.dart
import 'package:angular_router/angular_router.dart';
import '../route_paths.dart' as _parent;
export '../route_paths.dart' show idParam,getId;
class RoutePaths{
  //定义子路由的默认路由
  static final home = RoutePath(
    path:'',
    parent: _parent.RoutePaths.tasks,
  );
  //定义子路由下导航到任务信息页的路由
  static final task = RoutePath(
      path:':${_parent.idParam}',
      parent: _parent.RoutePaths.tasks,
  );
}
