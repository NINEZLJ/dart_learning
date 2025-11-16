//chapter16/popup_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [popupBindings],
  exports: [RelativePosition],
  directives: [
    MaterialButtonComponent,
    MaterialPopupComponent,
    PopupSourceDirective,
    MaterialDropdownSelectComponent,],
)
class AppComponent {
  //表示弹出框可见性的列表
  List<bool> visible = List.filled(11, false);

  //单选模型
  SelectionModel<RelativePosition> position =
  RadioGroupSingleSelectionModel(RelativePosition.OffsetBottomRight);

  //选择的方向
  RelativePosition get popupPosition => position.selectedValues.first;

  //手动指定弹出位置
  RelativePosition get customPosition => RelativePosition.OffsetBottomRight;

  //选项
  final SelectionOptions<RelativePosition> positions =
  SelectionOptions.fromList(positionMap.keys.toList());

  //标签生成函数
  ItemRenderer positionLabel =
    (position) => positionMap[position];

  //按钮标签
  String get buttonLabel => positionLabel(popupPosition);
}
//弹出位置集合
final positionMap = <RelativePosition, String>{
  //相对源的四个角
  RelativePosition.OffsetBottomRight: '右下角',
  RelativePosition.OffsetBottomLeft: '左下角',
  RelativePosition.OffsetTopRight: '右上角',
  RelativePosition.OffsetTopLeft: '左上角',
  //行内方向，沿x或y轴延伸方向
  RelativePosition.InlineBottom: '行内向下',
  RelativePosition.InlineBottomLeft: '行内向左和下',
  RelativePosition.InlineTop: '行内向上',
  RelativePosition.InlineTopLeft: '行内向左和上',
  //相对源的正方向
  RelativePosition.AdjacentTop: '上方',
  RelativePosition.AdjacentRight: '右方',
  RelativePosition.AdjacentLeft: '左方',
  RelativePosition.AdjacentBottom: '下方',
  //相对源的两个方向
  RelativePosition.AdjacentTopLeft: '左边与源对齐的上方',
  RelativePosition.AdjacentTopRight: '右边与源对齐的上方',
  RelativePosition.AdjacentLeftTop: '上边与源对齐的左方',
  RelativePosition.AdjacentRightTop: '上边与源对齐的右方',
  RelativePosition.AdjacentRightBottom: '下边与源对齐的右方',
  RelativePosition.AdjacentBottomRight: '右边与源对齐的下方',
  RelativePosition.AdjacentBottomLeft: '左边与源对齐的下方',
  RelativePosition.AdjacentLeftBottom: '下边与源对齐的左方',
};