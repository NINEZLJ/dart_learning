//chapter17/deadline_web/lib/src/plan/plan_add_component.dart
import 'dart:async';
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/utils/browser/window/module.dart';
import 'package:angular_router/angular_router.dart';
import 'package:angular_forms/angular_forms.dart';

import 'plan_service.dart';
import 'entity.dart';
import 'package:intl/intl.dart';
import '../route_paths.dart';

@Component(
  selector: 'plan-add',
  templateUrl: 'plan_add_component.html',
  directives: [
    coreDirectives,
    formDirectives,
    NgFor,
    NgIf,
    materialInputDirectives,
    MaterialDateTimePickerComponent,
    MaterialMultilineInputComponent,
    MaterialYesNoButtonsComponent,
    MaterialSubmitCancelButtonsDirective
  ],
  providers: [windowBindings,datepickerBindings,ClassProvider(PlanService)],
)



class PlanAddComponent{
  final PlanService _planService;
  final Router _router;
  Plan plan_add = Plan();
  //设置用户可选择的最小时间点
  DateTime minDateTime = DateTime.now();

  //定义日期格式
  DateFormat dateFormat = DateFormat("yy年MM月dd日");
  DateFormat timeFormat = DateFormat("HH时mm分");

  //控制yes按钮待定状态
  bool pending = false;

  //注入服务_planService 和路由 _router
  PlanAddComponent(this._planService,this._router){
    //初始化计划时间
    plan_add.plantime = DateTime.now().add(Duration(hours: 1));
  }

  //响应yes按钮的单击事件
  void add() async{
    pending = true;
    var dl = await _planService.post(plan_add);
    if(dl == null){
      getWindow().alert('添加失败！');
    }else{
      getWindow().alert('添加成功！');
    }
    pending = false;
  }

  //响应no按钮的单击事件 前往计划列表
  Future<NavigationResult> gotoList() =>
      _router.navigate(RoutePaths.plans.toUrl());
}
