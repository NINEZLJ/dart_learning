//chapter17/deadline_web/lib/src/plan/entity.dart
import 'package:json_string/json_string.dart';

class Plan with Jsonable{
  int id;
  //计划的标题
  String title;
  //计划的备注信息
  String remarks;
  //计划完成时间
  DateTime plantime;
  //实际完成时间 默认
  DateTime endtime;
  //计划的标记主题
  String theme;
  //计划完成状态 默认未完成 0表示未完成 1表示完成
  int complete;
  Plan({this.id,this.title,this.remarks,this.plantime,this.endtime,this.theme = '#5dbe8a',this.complete = 0});
  //将Dart对象转换为JSON数据
  @override
  Map<String, dynamic> toJson(){
    return {
      'id':id,
      'title':title,
      'remarks':remarks,
      'plantime':plantime?.toIso8601String(),
      'endtime':endtime?.toIso8601String(),
      'theme':theme,
      'complete':complete,
    };
  }
  //将JSON数据转换为Dart对象
  static Plan fromJson(Map<String,dynamic> json){
    return Plan(
        id:json['id'],
        title:json['title'],
        remarks:json['remarks'],
        plantime:DateTime.parse(json['plantime']),
        endtime:json['endtime'] == null ? null : DateTime.parse(json['endtime']),
        theme:json['theme'],
        complete:json['complete']
    );
  }
}