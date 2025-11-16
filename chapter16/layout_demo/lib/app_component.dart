//chapter16/layout_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';

import 'src/permanent_component.dart';
import 'src/persistent_component.dart';
import 'src/stackable_component.dart';
import 'src/temporary_component.dart';

@Component(
    selector: 'my-app',
    styleUrls: ['package:angular_components/app_layout/layout.scss.css','app_component.css'],
    templateUrl: 'app_component.html',
    directives: [
      PermanentComponent,
      PersistentComponent,
      TemporaryComponent,
      StackableComponent,
      MaterialButtonComponent,
      MaterialIconComponent,
      NgSwitch,
      NgSwitchWhen,
      NgSwitchDefault
    ]
)
class AppComponent {
  //缓存当前抽屉名
  String currentDrawer = '';
  //切换抽屉示例
  switchDrawer(String drawer){
    currentDrawer = drawer;
  }
}