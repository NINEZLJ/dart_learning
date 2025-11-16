//chapter14/child_component/lib/src/employee/employee_component.dart
import 'dart:async';

import 'package:angular/angular.dart';
import '../employee.dart';

@Component(
  selector:'employee',
  templateUrl: 'employee_component.html',
  directives: [coreDirectives],
)
class EmployeeComponent{
  //声明输入属性
  @Input('employee')
  Employee emp;
  //声明StreamController对象，该对象可以用于触发事件
  final _str = StreamController<String>();
  //声明输出属性add，对外部来说就是事件
  @Output('addString')
  get add => _str.stream;
  //用于处理click事件的函数
  void addStr(var str){
    //发送数据到事件
    _str.add(str);
  }
}
