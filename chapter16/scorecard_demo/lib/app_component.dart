//chapter16/scorecard_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/utils/browser/dom_service/angular_2.dart';
import 'package:angular_components/utils/browser/window/module.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [DomService,windowBindings],
  directives: [
    ScoreboardComponent,
    ScorecardComponent,
    NgFor],
)
class AppComponent {
  //预定义记分板类型变量
  final ScoreboardType selectable = ScoreboardType.selectable;
  final ScoreboardType toggle = ScoreboardType.toggle;
  final ScoreboardType radio = ScoreboardType.radio;
}
