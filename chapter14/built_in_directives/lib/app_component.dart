import 'package:angular/angular.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [coreDirectives],
)
class AppComponent {
  //用于属性指令ngClass
  bool isUppercase = true;
  bool isSpecial = false;
  bool isBold = true;
  bool isItalic = false;
  Map<String, bool> currentClasses = <String, bool>{};
  void setCurrentClasses() {
    currentClasses = <String, bool>{
      'bold': isBold,
      'italic': !isItalic,
      'uppercase': isUppercase
    };
  }

  //用于属性指令ngStyle
  Map<String, String> currentStyles = <String, String>{};
  void setCurrentStyles() {
    currentStyles = <String, String>{
      'font-style': isItalic ? 'italic' : 'normal',
      'font-weight': isBold ? 'bold' : 'normal',
      'font-size': isSpecial ? '24px' : '36px'
    };
  }

  //用于结构指令*ngIf
  bool isNull = true;
  //切换isNull的布尔值
  toggle(){
    isNull = isNull ? false : true;
  }

  //用于结构指令*ngFor
  //使用字面量初始化泛型为JieQi的列表
  List<JieQi> jieqiList = [
    JieQi(1,'雨水'),
    JieQi(2,'谷雨'),
    JieQi(3,'白露'),
    JieQi(4,'寒露'),
    JieQi(5,'霜降'),
    JieQi(6,'小雪'),
    JieQi(7,'大雪')];
  //根据id追踪
  Object trackById(int index, dynamic o) {
    return o is JieQi ? o.id : o;
  }

  //用于结构指令ngSwitch
  String color = 'Green';

  //用于模板引用变量
  String number;
  callPhone(var tel){
    number = tel;
  }

}
//JieQi类
class JieQi{
  int id;
  String label;
  JieQi(this.id,this.label);
}
