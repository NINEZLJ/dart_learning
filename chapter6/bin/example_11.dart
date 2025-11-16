//chapter6/example_11.dart
class Logger{
  final String name;
  bool mute = false;
  //在名字_cache前有下划线代表是库私有的
  //用于存储键是字符串 值是Logger对象的键值对集合
  static final Map<String, Logger> _cache =
  <String, Logger>{};
  //定义工厂构造函数
  //在工厂构造函数中无法访问this
  factory Logger(String name) {
    //判断_cache的键中是否存在参数值
    //若存在直接返回对应值
    //若不存在 则创建与参数值关联的键值对并返回关联的值
    return _cache.putIfAbsent(
        name, () => Logger._internal(name));
  }
  //私有构造函数
  Logger._internal(this.name);
  //方法
  void log(String msg) {
    if (!mute) print(msg);
  }
}
main(){
  //通过工厂构造函数创建实例
  //像普通构造函数一样调用工厂构造函数
  var logger1 = Logger('UI');
  var logger2 = Logger('UI');
  //判断是否是同一个实例
  print(identical(logger1,logger2));
  logger1.log('Button clicked');
}