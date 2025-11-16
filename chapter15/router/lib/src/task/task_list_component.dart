//chapter15/router/lib/src/task/task_list_component.dart
import 'package:angular/angular.dart';
import 'package:angular_router/angular_router.dart';

import 'task_service.dart';
import 'routes.dart';
@Component(
  selector: 'task-list',
  template: '''
  <ul *ngIf="tasks != null" class="list">
      <li *ngFor="let task of tasks"
          (click)="onSelect(task)">
          <span class="badge">{{task.id}}</span>
          <span class="text">{{task.task}}</span>
      </li>
  </ul>
  <router-outlet [routes]="Routes.all"></router-outlet>
  ''',
  styleUrls: ['task_list_component.css'],
  directives: [coreDirectives,routerDirectives],
  providers: [ClassProvider(TaskService)],
  exports: [RoutePaths,Routes],
)
class TaskListComponent with CanReuse{
  final TaskService _taskService;
  final Router _router;
  List<Task> tasks;
  TaskListComponent(this._taskService,this._router){
    //初始化任务列表tasks
    tasks =  _taskService.getAll();
  }
  //响应任务列表条目的单击事件
  void onSelect(Task task) {
    _gotoDetail(task.id);
  }
  //根据指定id构建导航到任务信息页的路由
  String _empUrl(int id) =>
      RoutePaths.task.toUrl(parameters: {idParam: '$id'});
  //导航到指定路由
  Future<NavigationResult> _gotoDetail(int id) =>
      _router.navigate(_empUrl(id));
}
