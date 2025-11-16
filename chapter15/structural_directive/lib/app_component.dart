//chapter15/structural_directive/lib/app_component.dart
import 'package:angular/angular.dart';
import 'src/repeat_directive.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [RepeatDirective],
)
class AppComponent {
}
