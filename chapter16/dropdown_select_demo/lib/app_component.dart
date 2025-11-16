//chapter16/dropdown_select_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_forms/angular_forms.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [popupBindings],
  directives: [
    MaterialDropdownSelectComponent,
    MaterialSelectDropdownItemComponent,
    DropdownSelectValueAccessor,
    MultiDropdownSelectValueAccessor,
    NgModel],
)
class AppComponent{
  //普通单选值
  String collegeValue;

  //简单List数据模型
  static List<String> colleges =<String>['文学院','哲学院','数学院','计算机学院'];

  //普通多选模型
  final SelectionModel<String> multiSelectModel = SelectionModel<String>.multi();

  //生成多选标签
  String get multiSelectLabel {
    var selectedValues = multiSelectModel.selectedValues;
    if (selectedValues.isEmpty) {
      return '选择学院';
    } else if (selectedValues.length == 1) {
      return selectedValues.first;
    } else {
      return '${selectedValues.first} + ${selectedValues.length - 1} 更多';
    }
  }

  //单选与Angular表单
  College selectionValue;

  //复杂模型数据
  static List<College> collegeList = <College>[
    College(1,'文学院'),
    College(2,'哲学院'),
    College(3,'数学院'),
    College(4,'计算机学院')
  ];

  //通过StringSelectionOptions类创建选择选项
  //其构造函数接收一个List对象
  StringSelectionOptions<College>  collegeOptions =
  StringSelectionOptions<College>(collegeList);

   //多选与Angular表单
  List<dynamic> selectionValues = [];

  //显示条目生成函数
  static final ItemRenderer itemRenderer =
      (item) => (item as HasUIDisplayName).uiDisplayName;

  //生成多选标签
  String get selectionValuesLabel {
    final size = selectionValues.length;
    if (size == 0) {
      return '选择学院';
    } else if (size == 1) {
      return itemRenderer(selectionValues.first);
    } else {
      return '${itemRenderer(selectionValues.first)} + ${size - 1} 更多';
    }
  }
}

//实现HasUIDisplayName接口
//由该对象组成的选项或列表不需要提供ItemRenderer函数
class College implements HasUIDisplayName{
    int id;
    String name;
    @override
    // TODO: 实现uiDisplayName
    String get uiDisplayName => name;
    College(this.id,this.name);
    @override
    String toString() => uiDisplayName;
}
