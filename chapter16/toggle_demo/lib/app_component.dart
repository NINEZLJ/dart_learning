//chapter16/toggle_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [MaterialToggleComponent],
)
class AppComponent {
  //切换按钮状态控制变量
  bool toggle1 = true;
  bool bluetooth = false;
  bool finddevice = false;
}
