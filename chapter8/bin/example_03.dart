//chapter8/example_03.dart
//缓存Object的接口
abstract class ObjectCache{
  Object getByKey(String key);
  void setByKey(String key, Object value);
}
//缓存字符串的接口
abstract class StringCache{
  String getByKey(String key);
  void setByKey(String key, String value);
}
//缓存任意对象的泛型接口
abstract class Cache<T>{
  T getByKey(String key);
  void setByKey(String key,T value);
}
//实现Cache接口
class CachePool<U> implements Cache<U>{
  final Map pool = Map();
  //实现getByKey方法 返回类型为泛型参数U
  @override
  U getByKey(String key){
    return pool[key];
  }
  //实现setByKey方法 返回类型为泛型参数U
  @override
  void setByKey(String key,U value){
    pool[key] = value;
  }
}
void main(){
  //创建实例 泛型参数为int
  var intMap = CachePool<int>();
  intMap.setByKey('first',1);
  print(intMap.getByKey('first'));

  //创建实例 泛型参数为String
  var stringMap = CachePool<String>();
  stringMap.setByKey('hi','hello');
  print(stringMap.getByKey('hi'));
}
