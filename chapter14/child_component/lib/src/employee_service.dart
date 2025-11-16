//chapter14/child_component/lib/src/employee_service.dart
import 'package:angular/angular.dart';
import 'employee.dart';

@Injectable()
class EmployeeService{
  Future<List<Employee>> getAll() async{
    var emps = [
      Employee(1, 'Mr. Nice',3000),
      Employee(2, 'Narco',3105),
      Employee(3, 'Bombasto',3988),
      Employee(4, 'Celeritas',3401),
      Employee(5, 'Magneta',9971),
      Employee(6, 'RubberMan',4533),
      Employee(7, 'Dynama',6720),
      Employee(8, 'Dr IQ',4907),
      Employee(9, 'Magma',5278),
      Employee(10, 'Tornado',7800)
    ];
    return emps;
  }
}