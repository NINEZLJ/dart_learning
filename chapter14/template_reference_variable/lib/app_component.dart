//chapter14/template_reference_variable/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_forms/angular_forms.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [formDirectives],
)
class AppComponent {
  String number;
  callPhone(var tel) {
    number = tel;
  }

  String name;
  String submitMessage = '';
  void onSubmit(NgForm form) {
    submitMessage = '提交表单的值是 ${form.value}';
  }
}
