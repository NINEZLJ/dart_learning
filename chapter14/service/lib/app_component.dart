//chapter14/service/lib/app_component.dart
import 'package:angular/angular.dart';
import 'src/employee.dart';
import 'src/employee_service.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [NgFor],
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
  void ngOnInit() {
    //在组件初始化时调用getEmployees方法
    getEmployees();
  }
  //使用服务对象_employeeService获取雇员列表
  void getEmployees() async{
    emps = await _employeeService.getAll();
  }
}
