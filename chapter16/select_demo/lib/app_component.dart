//chapter16/select_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [
    MaterialSelectComponent,
    MaterialSelectItemComponent,
    NgFor,
    displayNameRendererDirective],
)
class AppComponent {
  String season;

  //用作选项的列表
  static List<Season> seasonList = [
    Season('spring','春'),
    Season('summer','夏'),
    Season('autumn','秋'),
    Season('winter','冬'),
  ];

  //单选模型 接收的是String
  final SelectionModel<String> singleSelection =
  SelectionModel.single();

  //响应选项的trigger事件，将单选模型的值辅值给变量season
  void selected(){
    season = singleSelection.selectedValues.first;
  }

  //构建选择项 用于options参数
  final SelectionOptions<Season> seansonOptions =
  SelectionOptions.fromList(seasonList);

  //单选模型 接收单个Season对象 用于selection参数
  final SelectionModel<Season> singleSeasonSelection =
  SelectionModel.single();

  //多选模型 可接收多个Season对象 用于selection参数
  final SelectionModel<Season> multiSelection =
  SelectionModel.multi();

  //获取存储在多选模型中的已选项
  List<Season> get selectedList => multiSelection.selectedValues.toList();
}

//实现HasUIDisplayName接口的Season类
class Season implements HasUIDisplayName{
  String en;
  String cn;
  @override
  //实现uiDisplayName
  String get uiDisplayName => cn;
  Season(this.en,this.cn);
}