//chapter17/deadline_web/lib/src/plan/plan_edit_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/utils/browser/window/module.dart';
import 'package:angular_forms/angular_forms.dart';
import 'package:angular_router/angular_router.dart';
import 'package:intl/intl.dart';

import 'plan_service.dart';
import 'entity.dart';
import '../route_paths.dart';

@Component(
  selector: 'plan-edit',
  templateUrl: 'plan_edit_component.html',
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
//实现OnActivate接口
class PlanEditComponent implements OnActivate{
  final PlanService _planService;
  final Router _router;
  Plan plan_edit = Plan();

  //设置用户可选择的最小时间点
  DateTime minDateTime = DateTime.now();

  //定义日期显示格式
  DateFormat dateFormat = DateFormat("yy年MM月dd日");
  DateFormat timeFormat = DateFormat("HH时mm分");

  //控制yes按钮待定状态
  bool pending = false;

  //注入服务_planService 和路由 _router
  PlanEditComponent(this._planService,this._router);

  //实现onActivate路由生命周期函数
  @override
  void onActivate(RouterState previous, RouterState current) async{
    //解析当前路由的参数id
    var id = current.parameters['id'];
    //获取需要编辑的计划
    if(id != null){
      plan_edit = await _planService.getById(int.parse(id));
    }
  }

  //响应yes按钮的单击事件 更新计划
  void update() async{
    pending = true;
    var plan = await _planService.put(plan_edit);
    if(plan != null){
      plan_edit = plan;
      getWindow().alert('更新成功!');
    }else{
      getWindow().alert('更新异常!');
    }
    pending = false;
  }

  //响应no按钮的单击事件 前往计划列表
  Future<NavigationResult> gotoList() =>
      _router.navigate(RoutePaths.plans.toUrl());
}
