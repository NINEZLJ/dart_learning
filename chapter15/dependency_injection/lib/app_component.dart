import 'package:angular/angular.dart';
import 'src/employee/employee_list_component.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [EmployeeListComponent],
)
class AppComponent {
}
