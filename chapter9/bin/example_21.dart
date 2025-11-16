//chapter9/bin/example_21.dart
void main(){
  //获取当前日期和时间
  var now = DateTime.now();
  print(now);
  //使用本地时区创建一个新的DateTime
  var t1 = DateTime(2000);
  print(t1);
  //指定月份和日期
  var t2 = DateTime(2000, 1, 2);
  print(t2);
  //指定日期使用UTC时间
  var t3 = DateTime.utc(2000);
  print(t3);
  //解析ISO 8601日期
  var t4 = DateTime.tryParse('2000-01-01T00:00:00Z');
  print(t4);
}