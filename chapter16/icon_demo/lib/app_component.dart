//chapter16/icon_demo/lib/app_component.dart
import 'package:angular/angular.dart';
//导入组件库
import 'package:angular_components/angular_components.dart';
//导入模型类
import 'package:angular_components/model/ui/icon.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [MaterialIconComponent],
)
class AppComponent {
  //自定义图标颜色
  String iconColor = 'blue';
  //新建图标模型
  Icon iconModel = Icon('edit');
}
