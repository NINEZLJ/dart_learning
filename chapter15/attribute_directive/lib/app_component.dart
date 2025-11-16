//chapter15/attribute_directive/lib/app_component.dart
import 'package:angular/angular.dart';
import 'src/fontsize_directive.dart';
import 'src/auto_id_directive.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [FontsizeDirective,autoIdDirective],
)
class AppComponent {
}
