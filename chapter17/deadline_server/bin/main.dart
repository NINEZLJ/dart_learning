
void  main(){
  DateTime now = DateTime.now();
  DateTime start = DateTime(2020,8,1);

    var startMills = start.millisecondsSinceEpoch;
    var nowMills = now.millisecondsSinceEpoch;
    var mills1 = nowMills - startMills;
    var str;
      //相距天数
      var days = mills1~/(3600*24*1000);
      //小时
      var hours = (mills1%(3600*24*1000))~/(3600*1000);
      //分钟
      var minutes =(mills1%(3600*24*1000))%(3600*1000)~/(60*1000);
      //秒
      var seconds = (mills1%(3600*24*1000))%(3600*1000)%(60*1000)~/1000;

      if(days>0) str += '$days天';
      if(hours>0) str += '$hours时';
      if(minutes>0) str += '$minutes分';
      if(seconds>0) str += '$seconds秒';

     return str;
}