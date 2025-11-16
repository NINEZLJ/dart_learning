//chapter2/example_04.dart
void main(){
//不指定类型，赋值的类型作为推断类型的依据，这里为String类型
  final  name = '猫猫村长';
//可放在确定的类型前，共同修饰变量
  final  String  nickName = '猫猫';
//错误，final修饰的变量不能被修改
//name = '猫猫';
}
