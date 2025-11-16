//chapter15/lifecycle-hooks/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_forms/angular_forms.dart';

import 'src/hooks_component.dart';
import 'src/log_service.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [coreDirectives,formDirectives,HooksComponent],
  providers: [ClassProvider(LogService)],
)
class AppComponent{
  final LogService _log;
  String name = 'lei';
  AppComponent(this._log);
  //logs用于指向服务LogService中的logs
  List<String> get logs => _log.logs;
  //组件创建和销毁控制变量
  bool isShow = false;
  //组件创建或销毁控制方法
  toggleChild(){
    isShow = !isShow;
    //用于触发数据更新以更新视图
    _log.tick();
  }
}

