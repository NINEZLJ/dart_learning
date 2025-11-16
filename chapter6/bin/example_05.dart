//chapter6/example_05.dart
class Point{
  num x, y;
  //同名构造函数
  Point(this.x,this.y);
  //命名构造函数origin
  Point.origin(){
    x = 0;
    y = 0;
  }
  //命名构造函数fromJson
  Point.fromJson(Map json){
    this.x = json['x'];
    this.y = json['y'];
  }
}
void main(){
  //使用命名构造函数origin来创建实例
  var p1 = Point.origin();
  print('p1:(${p1.x},${p1.y})');
  //创建json数据，很多情况下Map类型等同于json
  Map data = {'x':1,'y':2};
  //使用命名构造函数fromJson来创建实例
  var p2 = Point.fromJson(data);
  print('p2:(${p2.x},${p2.y})');
}