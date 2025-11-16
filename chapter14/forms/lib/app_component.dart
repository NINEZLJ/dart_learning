//chapter14/forms/lib/app_component.dart
import 'dart:convert';

import 'package:angular/angular.dart';
import 'package:angular_forms/angular_forms.dart';
import 'src/employee.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [coreDirectives,formDirectives],
)
class AppComponent {
  //表单中下拉列表需要的选项列表
  static const List<String> deps = ['设计部','技术部','财务部','行政部'];
  //初始化表单模型数据
  Employee model = Employee(1,'姚环',23,deps[0]);
  bool submitted = false;
  //用于存储表单数据
  String data;
  //用于更新表单数据
  void onSubmit(val){
    //接收表单中的数据并编码为json
    data = json.encode(val);
  }
}
