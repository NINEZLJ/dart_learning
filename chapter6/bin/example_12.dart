//chapter6/example_12.dart
import 'dart:math';
class Point {
  num x, y;
  Point(this.x, this.y);
  //实例方法
  num distanceTo(Point other) {
    var dx = x - other.x;
    var dy = y - other.y;
    return sqrt(dx * dx + dy * dy);
  }
}