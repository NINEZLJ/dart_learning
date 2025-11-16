//chapter16/dialog_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [overlayBindings],
  directives: [
    MaterialDialogComponent,
    MaterialButtonComponent,
    MaterialIconComponent,
    ModalComponent,
    AutoFocusDirective,
    AutoDismissDirective,
    NgIf,],
)
class AppComponent {
  //基本对话框控制变量
  bool basicDialog = false;
  //滚动对话框控制变量
  bool scrollingDialog = false;
  //信息对话框控制变量
  bool infoDialog = false;
  //自动关闭对话框控制布尔量
  bool autoDismissDialog = false;
  //带标题背景对话框控制布尔量
  bool headeredDialog = false;
  //错误对话框控制变量
  bool erroDialog = false;
  //全屏对话框控制变量
  bool fullscreenDialog = false;
  //全屏状态
  bool isInFullscreenMode = false;
  //错误信息
  String dialogWithErrorErrorMessage;
  //在错误信息有和无间切换
  void toggleErrorMessage() {
    if (dialogWithErrorErrorMessage == null) {
      dialogWithErrorErrorMessage = '自定义错误信息';
    } else {
      dialogWithErrorErrorMessage = null;
    }
  }
}
