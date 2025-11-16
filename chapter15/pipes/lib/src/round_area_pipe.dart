//chapter15/pipes/lib/src/round_area_pipe.dart
import 'package:angular/angular.dart';

@Pipe('roundArea')
class RoundAreaPipe extends PipeTransform{
  //半径作为参数 并返回圆的面积
  num transform(num r){
    var pi = 3.14;
    return 2*pi*r;
  }
}