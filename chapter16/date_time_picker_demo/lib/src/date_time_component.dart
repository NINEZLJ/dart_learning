//chapter16/date_time_picker_demo/lib/src/date_time_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/utils/browser/window/module.dart';
@Component(
  selector: 'date-time',
  templateUrl: 'date_time_component.html',
  providers: [windowBindings, datepickerBindings],
  directives: [
    MaterialDatepickerComponent,
    MaterialTimePickerComponent,
    MaterialDateTimePickerComponent,],
)
class DateTimeComponent {
  //用于绑定到日期选择器
  Date date = Date.today();

  //用于绑定到时间选择器
  DateTime time = DateTime.now();

  //用于绑定到日期时间选择器
  DateTime dateTime = DateTime.now();
}
