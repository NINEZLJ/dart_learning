//chapter14/angulardart/web/main.dart
//导入angular库
import 'package:angular/angular.dart';
//导入项目根组件，该文件是由AngularDart编译器生成的
import 'package:angulardart/app_component.template.dart' as ng;
//main()是所有dart应用程序的执行起点函数
void main(){
  //runApp()是angular应用程序的启动函数
  //将AppComponent作为根组件来启动应用程序
  //调用时采用类名加后缀NgFactory
  runApp(ng.AppComponentNgFactory);
}
