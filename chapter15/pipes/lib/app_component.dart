//chapter15/pipes/lib/app_component.dart
import 'dart:async';

import 'package:angular/angular.dart';
import 'package:angular_forms/angular_forms.dart';
import 'src/round_area_pipe.dart';
import 'src/prefix_pipe.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [coreDirectives,formDirectives],
  pipes: [commonPipes,RoundAreaPipe,PrefixPipe,PrefixImpurePipe],
)
class AppComponent {
  DateTime birthday = DateTime(2020,6,25);
  String   str = 'Lower Upper';
  int      number = 99;
  //切换控制变量
  bool toggle = true;
  //格式化字符串
  get format => toggle ? 'yMMdd' : 'MM/dd/yy';
  //切换控制方法
  void toggleFormat() {
    toggle = !toggle;
  }

  List<String> list;
  AppComponent(){
    reset();
  }
  void addStr(String str){
    list.add(str);
  }
  void reset(){
    list = ['Bombasto','RubberMan','Magneta','Magma'];
  }

  //Stream控制器
  StreamController<String> st = StreamController<String>();
  //返回st的流对象
  Stream<String> get message => st.stream;
  //触发事件并传递数据
  addMes(String str){
    st.add(str);
  }
}
