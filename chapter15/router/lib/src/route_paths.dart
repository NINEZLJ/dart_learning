//chapter15/router/lib/src/route_paths.dart
import 'package:angular_router/angular_router.dart';
const idParam = 'id';
class RoutePaths{
  static final tasks = RoutePath(path:'tasks');
  static final employees = RoutePath(path:'employees');
  static final employee = RoutePath(path: '${employees.path}/:$idParam,:other');
}

int getId(Map<String,String> parameters){
  final id = parameters[idParam];
  return id == null ? null : int.parse(id);
}