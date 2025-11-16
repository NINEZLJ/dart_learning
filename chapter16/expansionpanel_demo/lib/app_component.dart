//chapter16/expansionpanel_demo/lib/app_component.dart
import 'dart:async';
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/model/action/async_action.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [overlayBindings],
  directives: [
    AutoFocusDirective,
    MaterialInputComponent,
    MaterialDialogComponent,
    MaterialYesNoButtonsComponent,
    MaterialIconComponent,
    MaterialExpansionPanelSet,
    MaterialExpansionPanel,
    MaterialExpansionPanelAutoDismiss,
    ModalComponent],
)
class AppComponent{
  //对话框显示控制属性
  bool showConfirmation = false;
  //完成对象，包含完成状态和信息
  Completer<bool> dialogFutureCompleter;
  //显示对话框函数
  void showConfirmationDialog(AsyncAction event) {
    showConfirmation = true;
    //初始完成对象
    dialogFutureCompleter = Completer();
    //事件对象根据对话框完成状态控制是否取消
    event.cancelIf(dialogFutureCompleter.future);
  }
  //关闭对话框函数
  void closeDialog(bool proceed) {
    showConfirmation = false;
    if (dialogFutureCompleter != null) {
      //设置完成状态
      dialogFutureCompleter.complete(!proceed);
    }
  }
}
