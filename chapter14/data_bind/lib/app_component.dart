import 'package:angular/angular.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
)
class AppComponent {
  //用于插值
  String title = 'Angular Web';
  String name = 'Jobs';

  //用于属性绑定
  String imgPath = '/favicon.png';
  bool   isAble = true;

  //用于CSS类绑定
  String textStyle = "bold italic";
  bool   isUppercase = true;

  //用于样式绑定
  bool isSpecial = false;
  bool canSave = true;

  //用于事件绑定
  String value;
  void onSetValue(var val){
    value = val;
  }
}
