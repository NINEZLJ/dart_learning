//chapter15/lifecycle-hooks/lib/src/log_service.dart
import 'package:angular/angular.dart';
@Injectable()
class LogService{
  //缓存日志
  List<String> logs = [];
  //添加日志
  void log(String msg){
    logs.add(msg);
  }
  //安排视图刷新以确保显示及时
  tick() => Future(() {});
}