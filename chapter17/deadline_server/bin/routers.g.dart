//chapter17/deadline_server/bin/routers.g.dart
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routers.dart';

// **************************************************************************
// ShelfRouterGenerator
// **************************************************************************

Router _$DlRouter(Dl service) {
  final router = Router();
  router.add('GET', r'/plans', service._getAll);
  router.add('GET', r'/plan/<id>', service._getById);
  router.add('POST', r'/plan', service._create);
  router.add('PUT', r'/plan/<id>', service._update);
  router.add('PUT', r'/plan/<id>/<status>', service._updateStatus);
  router.add('DELETE', r'/plan/<id>', service._delete);
  router.all(r'/<ignored|.*>', service._notFound);
  return router;
}
