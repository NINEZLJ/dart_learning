//chapter8/example_04.dart
//定义泛型方法 可为方法提供泛型参数
T first<T>(List<T> ts) {
  //用泛型参数定义局部变量
  T tmp;
  tmp = ts[0];
  return tmp;
}
void main(){
  //使用泛型方法 泛型参数为int
  var intList = [1,2,3];
  print(first<int>(intList));

  //使用泛型方法 泛型参数为String
  var strList = ['one','two','three'];
  print(first<String>(strList));
}
