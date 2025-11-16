//chapter8/example_05.dart
//定义基础类
class BaseClass{}
//定义子类
class Extender extends BaseClass{}
//限制泛型参数的类型
class Generic<T extends BaseClass>{
  //覆写toString方法
  @override
  String toString() {
    return 'Generic<$T>的实例';
  }
}
void main(){
  //使用基础类作为泛型参数
  var baseGen = Generic<BaseClass>();
  print(baseGen);

  //使用子类作为泛型参数
  var exteGen = Generic<Extender>();
  print(exteGen);
}