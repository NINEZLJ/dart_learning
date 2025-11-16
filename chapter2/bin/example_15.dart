//chapter2/example_15.dart
void main(){
  var  map = {
    1: 'partridge',
    'second': 'turtledoves',
    'age': 32
  };
  //打印原map
  print('原map：$map');
  //获取map集合中键为age的值
  print('map的键值对数量：${map['age']}');
  //向map集合中的添加键值对
  map['name']= 'Bob';
  print('添加键值对后的map：$map');
  //修改map集合中键为name的值
  map['name']= 'Jobs';
  print('修改键的值后的map：$map');
  //判断map集合中是否包含键age
  print('map集合中是否包含键age：${map.containsKey('age')}');
  //判断map集合中是否包含值32
  print('map集合中是否包含值32：${map.containsValue(32)}');

  //构建Map类型的编译时常量
  final constantMap = const {
    2:'helium',
    10:'neon',
    18:'argon',
  };
}