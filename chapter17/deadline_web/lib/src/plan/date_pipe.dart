//chapter17/deadline_web/lib/src/plan/date_pipe.dart
import 'package:angular/angular.dart';
import 'entity.dart';
//时间间隔计算管道
@Pipe('timeInterval', pure: true)
class TimeIntervalPipe implements PipeTransform{
  String transform(DateTime now,DateTime plantime) {
    if (plantime == null) return null;
    var planMills = plantime.millisecondsSinceEpoch;
    var nowMills = now.millisecondsSinceEpoch;
    //计划期限内
    if(nowMills < planMills){
      var mills = planMills - nowMills;
      return '${_str(mills)}';
    }
    //超时
    if(nowMills > planMills){
      var mills = nowMills - planMills;
      return '${_str(mills)}';
    }
  }
  //计算 天 时 分 秒
  String _str(int mills){
    var str = '';
    //相距天数
    var days = mills~/(3600*24*1000);
    //小时
    var hours = (mills%(3600*24*1000))~/(3600*1000);
    //分钟
    var minutes =(mills%(3600*24*1000))%(3600*1000)~/(60*1000);
    //秒
    var seconds = (mills%(3600*24*1000))%(3600*1000)%(60*1000)~/1000;

    if(days>0) str += '$days天';
    if(hours>0) str += '$hours时';
    if(minutes>0) str += '$minutes分';
    if(seconds>=0) str += '$seconds秒';

    return str;
  }
}
//根据complete值过滤集合集合
@Pipe('complete', pure: true)
class CompletePipe implements PipeTransform{
  List<Plan> transform(List<Plan> value,int complete){
   return value.where((plan) => plan.complete == complete).toList();
  }
}
