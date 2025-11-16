//chapter9/bin/example_05.dart

//指定库前缀 也可以叫别名
//使用该库的成员必需指定前缀
import 'dart:collection' as co;

void main(){
  //通过库前缀co使用库成员Queue类
  co.Queue<int> queue;
}
