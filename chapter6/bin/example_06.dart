//chapter6/example_06.dart
class Point{
  num x, y;
  //同名构造函数
  Point(this.x,this.y);
  //命名构造函数origin
  Point.origin(){
    x = 0;
    y = 0;
  }
  //命名构造函数fromJson使用初始化列表为属性赋值
  Point.fromJson(Map json):x = json['x'],y = json['y'];
}
void main(){
  Map data= {'x':1,'y':2};
  var p1 =  Point.fromJson(data);
  print('p1:(${p1.x},${p1.y})');
}
