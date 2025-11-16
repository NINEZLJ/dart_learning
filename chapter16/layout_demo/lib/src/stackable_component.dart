//chapter16/layout_demo/lib/src/stackable_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';

@Component(
    selector: 'stackable-drawer',
    styleUrls: ['package:angular_components/app_layout/layout.scss.css'],
    templateUrl: 'stackable_component.html',
    directives: [
      MaterialButtonComponent,
      MaterialIconComponent,
      MaterialStackableDrawerComponent,
      MaterialListComponent,
      MaterialListItemComponent
    ]
)
class StackableComponent {
  //用于控制抽屉1的打开或关闭
  bool drawer1Visable = false;
  //用于控制抽屉2的打开或关闭
  bool drawer2Visable = false;
}