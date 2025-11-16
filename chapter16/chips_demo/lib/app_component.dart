//chapter16/chips_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [
    MaterialChipsComponent,
    MaterialChipComponent,
    displayNameRendererDirective,
    MaterialIconComponent,
    NgFor],
)
class AppComponent {
  //Label实现了HasUIDisplayName接口
  //选择模型的泛型为<HasUIDisplayName>
  //需要同指令displayNameRenderer一起使用
  //SelectionModel.multi()方法返回选择模型SelectionModel
  //selectedValues参数用于传递一个任意类型的列表
  SelectionModel<HasUIDisplayName> labelSelection = _labelSelectionModel();
  static SelectionModel<HasUIDisplayName> _labelSelectionModel() =>
      SelectionModel.multi(selectedValues: [
        Label('书法'),
        Label('国画'),
        Label('诗歌'),
        Label('元曲')
      ]);

  //Subject未实现HasUIDisplayName接口
  //选择模型的泛型为<Subject>
  //需要同渲染函数renderSubjectChip一起使用
  SelectionModel<Subject> subjectSelection =_subjectSelectionModel();
  static SelectionModel<Subject> _subjectSelectionModel() =>
      SelectionModel.multi(selectedValues: [
        Subject(1,'语文'),
        Subject(1,'数学'),
        Subject(1,'物理'),
        Subject(1,'美术')
      ]);
  //渲染函数
  ItemRenderer<dynamic> renderSubjectChip =
      (dynamic protoChip) {
      return protoChip.name;
  };
  //Subject未实现HasUIDisplayName接口
  //需要同渲染函数renderSubjectChip一起使用
  //通过响应remove事件移除subjects列表条目
  List<Subject> subjects =  [
    Subject(1,'语文'),
    Subject(1,'数学'),
    Subject(1,'物理'),
    Subject(1,'美术')
  ];
  //Label实现了HasUIDisplayName接口
  //需要同指令displayNameRenderer一起使用
  //通过响应remove事件移除labels列表条目
  List<Label> labels =  [
    Label('书法'),
    Label('国画'),
    Label('诗歌'),
    Label('元曲')
  ];
  //向labels列表添加新条目
  void add(String val){
    labels.add(Label(val));
  }
}
//定义实现HasUIDisplayName接口的Label类
class Label implements HasUIDisplayName{
  @override
  // TODO: 实现 uiDisplayName
  String get uiDisplayName => name;
  String name;
  Label(this.name);
}
//定义一个普通类Subject
class Subject{
  int id;
  String name;
  Subject(this.id,this.name);
}
