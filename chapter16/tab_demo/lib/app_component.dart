//chapter16/tab_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [
    FixedMaterialTabStripComponent,
    MaterialTabPanelComponent,
    MaterialTabComponent,
    DeferredContentDirective],
)
class AppComponent {
  //选项卡默认索引
  var tabIndex = 0;
  //选项标签列表
  var tabLabels = <String>['选项1','选项2','选项3'];
  //用于响应选项更改事件
  void onTabChange(TabChangeEvent event) {
    tabIndex = event.newIndex;
  }
}
