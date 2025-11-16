//chapter14/child_component/lib/app_component.dart
import 'package:angular/angular.dart';

import 'src/employee.dart';
import 'src/employee_service.dart';
import 'src/employee/employee_component.dart';
import 'src/sizer_component.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [coreDirectives,EmployeeComponent,SizerComponent],
  providers: [ClassProvider(EmployeeService)],
)
class AppComponent implements OnInit{
  //定义一个EmployeeService类型的私有变量
  final EmployeeService _employeeService;
  List<Employee> emps;
  //注入服务
  AppComponent(this._employeeService);
  //覆写ngOnInit方法
  @override
  void ngOnInit(){
    //在组件初始化时调用getEmployees方法
    getEmployees();
  }
  //使用服务对象_employeeService获取雇员列表
  void getEmployees() async{
    emps = await _employeeService.getAll();
  }

  //被选中的雇员
  Employee selected;
  //更新选中的雇员
  void onSelect(Employee emp){
    selected = emp;
  }

  //用于接收数据
  String recever;
  //响应add事件的处理程序
  onAdd(var event){
    recever = event;
  }

  //用于双向数据绑定
  int fontSizePx=10;
}
