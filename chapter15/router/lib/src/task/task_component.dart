//chapter15/router/lib/src/task/task_component.dart
import 'package:angular/angular.dart';
import 'package:angular_router/angular_router.dart';

import 'task_service.dart';
import 'route_paths.dart';

@Component(
  selector: 'task',
  template: '''
    <div *ngIf="task!= null">
        <div>
            <label>id: </label>{{task.id}}</div>
        <div>
            <label>任务: </label>{{task.task}}
        </div>
        <button (click)="goBack()">返回</button>
    </div>
  ''',
  styleUrls: ['task_component.css'],
  directives: [coreDirectives],
)
class TaskComponent implements OnActivate{
  final TaskService _taskService;
  final Router _router;
  Task task;
  //注入服务TaskService和Router
  TaskComponent(this._taskService,this._router);
  //跳转到子路由的默认路由
  Future<NavigationResult> goBack(){
    _router.navigate(RoutePaths.home.toUrl());
  }

  //实现路由器生命周期函数onActivate
  //用于初始化数据
  @override
  void onActivate(RouterState previous, RouterState current) {
    var id = getId(current.parameters);
    task = _taskService.getById(id);
  }


}