//chapter16/list_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [
    MaterialIconComponent,
    MaterialListComponent,
    MaterialListItemComponent,],
)
class AppComponent {
  //自定义列表背景颜色
  String bgColor = '#f0c9cf';
  //响应列表条目的trigger事件
  void toggleColor(String color){
    bgColor = color;
  }
}
