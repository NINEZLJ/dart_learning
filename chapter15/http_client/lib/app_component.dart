//chapter15/http_client/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_forms/angular_forms.dart';
import 'src/service.dart';
import 'src/employee.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [EmployeeService],
  directives: [NgFor,NgIf,formDirectives],
)
class AppComponent implements OnInit{
  //服务实例
  final EmployeeService _employeeService;
  //缓存雇员列表
  List<Employee> emps = List<Employee>();
  //缓存通过id获取的雇员信息
  Employee emp_get;
  //缓存添加雇员的信息
  Employee emp_add = Employee();
  //注入服务
  AppComponent(this._employeeService);
  @override
  void ngOnInit()async{
    //从服务端获取雇员列表
    var all = await _employeeService.getAll();
    //向雇员列表emps中添加服务端获取的雇员信息
    emps.addAll(all);
  }
  void getById(String id)async{
    //将通过id获取的雇员赋值给emp_get
    emp_get = await _employeeService.getById(int.parse(id));
  }
  void add()async{
    //向服务端发出新增请求
    var emp= await _employeeService.post(emp_add);
    //将新增雇员添加到雇员列表emps中
    emps.add(emp);
  }
}

