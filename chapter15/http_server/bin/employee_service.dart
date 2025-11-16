//chapter15/http_server/bin/employee_service.dart
import 'employee.dart';
class EmployeeService{
  var emps = [
    Employee(id:5,name:'Magneta',salary:9971),
    Employee(id:6,name:'RubberMan',salary:4533),
    Employee(id:7,name:'Dynama',salary:6720),
    Employee(id:8,name:'Dr IQ',salary:4907),
    Employee(id:9,name:'Magma',salary:5278),
    Employee(id:10,name:'Tornado',salary:7800)
  ];
  List<Employee> getAll(){
    //返回整个emps列表
    return emps;
  }
  Employee getById(int id){
    //根据id从emps列表中返回单个Employee实例
    return emps.firstWhere((emp)=> emp.id == id,orElse: (){
      //emps列表中不存在id相匹配的实例时 返回null
      return null;
    });
  }
}