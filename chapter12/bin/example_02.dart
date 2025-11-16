//chapter12/bin/example_02.dart
//导入扩展库
import 'string_apis.dart';
main(){
  //使用扩展方法parseInt() 该方法覆盖原有API
  print('${'12'.parseInt()}');
  //使用扩展方法doubleIt() 该方法覆盖原有APIs
  print('${'go'.doubleIt()}');
}