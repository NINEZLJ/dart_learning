//chapter2/example_14.dart
void main(){
  var  map = {
    1: 'partridge',
    'second': 'turtledoves',
    'age': 32
  };
  //打印map集合的键值对数量
  print('map的键值对数量：${map.length}');
  //返回map集合中的所有键
  print('map中的所有键：${map.keys}');
  //返回map集合中的所有值
  print('map中的所有值：${map.values}');
}