//chapter9/bin/example_15.dart
void main(){
  var sb = StringBuffer();
  //向字符串缓冲区写入数据
  sb..write('Use a StringBuffer for ')
    ..writeAll(['efficient', 'string', 'creation'], ' ')
    ..write('.');
  var fullString = sb.toString();
  //打印最终字符串
  print(fullString);
  //清空字符串缓冲区
  sb.clear();
}