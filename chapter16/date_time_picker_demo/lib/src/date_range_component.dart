//chapter16/date_time_picker_demo/lib/src/date_range_component.dart
import 'package:angular/angular.dart';
import 'package:quiver/time.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/utils/browser/window/module.dart';
@Component(
  selector: 'date-range',
  templateUrl: 'date_range_component.html',
  providers: [windowBindings, datepickerBindings],
  directives: [
    MaterialDateRangePickerComponent],
)
class DateRangeComponent {
  //日期选择器预设列表
  List<DatepickerPreset> presets;

  //用于绑定日期范围range
  DatepickerComparison range;
  DatepickerComparison emptyRange;

  //日期范围对象 与输入属性[minDate]和[maxDate]配合使用
  DateRange limitRange = DateRange(Date.today().add(months: -3), Date.today());

  DateRangeComponent() {
    //创建一个本地时钟
    var clock = Clock();
    //默认日期选择器预设列表接收一个时钟对象
    presets = defaultPresets(clock);
    //预设range的日期选择范围为本周
    range = DatepickerComparison.noComparison(presets
        .singleWhere((preset) => preset.range.title == 'This week')
        .range);
  }
}