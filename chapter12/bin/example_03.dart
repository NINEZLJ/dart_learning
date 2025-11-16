//chapter12/bin/example_03.dart
import 'string_apis.dart';
main(){
  var v = '12';
  //类型推断
  print(v.parseInt());
  //通过扩展名显式调用
  print(parsingString('Go').doubleIt());
}