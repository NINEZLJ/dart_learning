//chapter8/example_02.dart
//定义泛型类 泛型参数T
class ClassName<T>{
  //泛型参数定义实例变量
  T t;
  //定义实例方法 方法的返回值和参数都可以使用泛型参数T
  T method(List<T> ts){
    //泛型参数T定义局部变量
    T ts1;
    ts1 = ts[0];
    return ts1;
  }
}