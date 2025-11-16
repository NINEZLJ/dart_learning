//chapter16/button_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [
    MaterialButtonComponent,
    MaterialIconComponent,
    MaterialFabComponent],
)
class AppComponent{
  //记录事件触发次数
  int i=0;
  //响应按钮trigger事件
  trigger(){
   ++i;
  }
}
