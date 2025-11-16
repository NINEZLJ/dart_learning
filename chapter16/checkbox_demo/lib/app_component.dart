//chapter16/checkbox_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [
    MaterialCheckboxComponent,
    MaterialIconComponent,
    MaterialIconComponent,
    MaterialToggleComponent],
)
class AppComponent {
  //初始化各个状态值
  //禁用状态
  bool disabledState = false;
  //选择状态
  bool checkedState = false;
  //不确定状态
  bool indeterminateState = false;
  //不确定行为
  bool indeterminateBehavior = false;
  //状态字符串
  String statusStr;
}
