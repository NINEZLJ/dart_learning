//chapter16/stepper_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/model/action/async_action.dart';
import 'package:angular_components/utils/angular/scroll_host/angular_2.dart';
import 'package:angular_components/utils/browser/dom_service/angular_2.dart';
import 'package:angular_components/utils/browser/window/module.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [scrollHostProviders,DomService,windowBindings],
  directives: [
    MaterialStepperComponent,
    StepDirective,
    SummaryDirective,
    MaterialButtonComponent],
)
class AppComponent{
  //该方法用于响应continue和cancel事件
  void validDelayedCheck(AsyncAction<bool> action) {
    //在这里没有做实际的验证操作，而是延迟一秒后允许continue和cancel操作继续执行
    action.cancelIf(Future.delayed(const Duration(seconds: 1), () {
      //不取消
      return false;
    }));
  }
}
