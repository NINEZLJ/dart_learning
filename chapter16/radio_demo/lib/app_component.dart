//chapter16/radio_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [
    MaterialRadioComponent,
    MaterialRadioGroupComponent,
    NgFor],
)
class AppComponent {
  //设置单选按钮状态
  bool radio1 = false;
  bool radio2 = true;
  bool radio3 = false;
  bool radio4 = true;

  //已选选项
  String selectedOption;

  //定义单选模型
  final SelectionModel selectionModel = SelectionModel.single();

  //获取单选模型的值
  dynamic get selectedValue =>
      selectionModel.selectedValues.isEmpty ? '未知':
          selectionModel.selectedValues.first;

  //构建选项
  List<Option> options = [
    Option('梨','pear'),
    Option('香蕉','banana'),
    Option('桃子','peach'),
    Option('其它','others')
  ];
}
//定义选项类
class Option{
  String label;
  String value;
  Option(this.label,this.value);
}