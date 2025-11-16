//chapter16/date_time_picker_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'src/date_range_component.dart';
import 'src/date_time_component.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [DateRangeComponent,DateTimeComponent],
)
class AppComponent {
}
