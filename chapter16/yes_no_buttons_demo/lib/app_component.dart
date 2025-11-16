//chapter16/yes_no_buttons_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/utils/browser/dom_service/angular_2.dart';
import 'package:angular_components/utils/browser/window/module.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [DomService,windowBindings],
  directives: [
    MaterialYesNoButtonsComponent,
    MaterialSaveCancelButtonsDirective,
    MaterialSubmitCancelButtonsDirective],
)
class AppComponent {
  //初始化待定状态
  bool pending = false;
  //响应yes事件
  void save(){
    pending = true;
    Future.delayed(Duration(seconds: 2),() => pending = false);
  }
}
