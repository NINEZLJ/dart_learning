//chapter13/bin/shelf_router_generator.g.dart
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shelf_router_generator.dart';

// **************************************************************************
// ShelfRouterGenerator
// **************************************************************************
//与路由定义类App关联的函数
Router _$AppRouter(App service) {
  final router = Router();
  router.add('GET', r'/users/<userName>/whoami', service._users);
  router.add('GET', r'/users/<userName>/<userId>', service._usersId);
  router.add(
      'GET', r'/users/<userName>/messages/<msgId|[0-9]+>', service._msgId);
  router.mount(r'/article/', service._art);
  router.all(r'/<ignored|.*>', service._notFound);
  return router;
}
//与路由定义类Art关联的函数
Router _$ArtRouter(Art service) {
  final router = Router();
  router.add('GET', r'/<articleId>', service._articleId);
  router.all(r'/<ignored|.*>', service._notFound);
  return router;
}
