// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routers.dart';

// **************************************************************************
// ShelfRouterGenerator
// **************************************************************************

Router _$EmpRouter(Emp service) {
  final router = Router();
  router.add('GET', r'/emp/<empId>', service._getById);
  router.add('GET', r'/emps', service._getAll);
  router.add('POST', r'/emp', service._create);
  router.all(r'/<ignored|.*>', service._notFound);
  return router;
}
