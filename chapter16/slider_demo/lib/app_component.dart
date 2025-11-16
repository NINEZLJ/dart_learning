//chapter16/slider_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
//导入DomService 用于跨组件同步DOM操作
//例如：在UI更新或应用程序事件后检查更改
import 'package:angular_components/utils/browser/dom_service/angular_2.dart';
//导入windowBindings
//提供在Angular中绑定使用的Document、HtmlDocument和Window
import 'package:angular_components/utils/browser/window/module.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [DomService,windowBindings],
  directives: [MaterialSliderComponent],
)
class AppComponent{
  //用于绑定到滑动条组件的value属性
  int value1 = 10;
  int value2 = 30;
  int value3 = 70;
}
