//chapter15/pipes/lib/src/prefix_pipe.dart
import 'package:angular/angular.dart';

@Pipe('prefix')
class PrefixPipe extends PipeTransform{
  //第一个参数是字符串类型的列表 第二个参数表示字符串前缀
  List<String> transform(List<String> list,String prefix){
    //返回符合前缀prefix的字符串的新列表
   return list.where((str)=> str.startsWith(prefix)).toList();
  }
}

@Pipe('prefixImpure',pure: false)
class PrefixImpurePipe extends PrefixPipe{

}