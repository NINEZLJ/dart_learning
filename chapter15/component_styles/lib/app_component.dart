//chapter15/component_styles/lib/app_component.dart
import 'package:angular/angular.dart';
import 'src/child/child_component.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [ChildComponent],
)
class AppComponent {
}
