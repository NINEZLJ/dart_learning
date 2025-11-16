//chapter17/deadline_web/lib/src/plan/plan_list_component.dart
import 'dart:async';
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/utils/browser/window/module.dart';
import 'package:angular_router/angular_router.dart';

import 'plan_service.dart';
import 'entity.dart';
import 'date_pipe.dart';
import '../route_paths.dart';

@Component(
  selector: 'plan-list',
  styleUrls: ['plan_list_component.css'],
  templateUrl: 'plan_list_component.html',
  directives: [
    MaterialListComponent,
    MaterialListItemComponent,
    MaterialCheckboxComponent,
    MaterialIconComponent,
    MaterialButtonComponent,
    MaterialTooltipDirective,
    coreDirectives,
    NgFor,
    NgIf,
  ],
  providers: [popupBindings, windowBindings,ClassProvider(PlanService)],
  pipes: [TimeIntervalPipe, CompletePipe, AsyncPipe, DatePipe],
)
class PlanListComponent implements OnInit {
  final PlanService _planService;
  //储存完成状态的计划
  List<Plan> plans_complete = <Plan>[];
  //储存未完成状态的计划
  List<Plan> plans_uncomplete = <Plan>[];
  DateTime time_now = DateTime.now();
  Timer _timer;
  final Router _router;

  PlanListComponent(this._planService, this._router) {
    //定时器 没隔1秒更新一次time_now的值
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      time_now = DateTime.now();
    });
  }

  @override
  Future<Null> ngOnInit() async {
    //获取所有计划
    var plans_get = await _planService.getAll();
    if (plans_get != null) {
      //根据计划完成状态分组
      plans_get.forEach((item) {
        if (item.complete == 1) {
          plans_complete.add(item);
        } else {
          plans_uncomplete.add(item);
        }
      });
      //根据计划事件排序
      plans_uncomplete.sort(sortByPlantime);
      plans_complete.sort(sortByPlantime);
    }
  }

  //更新指定id的计划
  void edd(int id) async {
    var index = plans_uncomplete.indexWhere((d) => d.id == id);
    if (index != null) {
      var dl2 = await _planService.put(plans_uncomplete[index]);
      plans_uncomplete[index] = dl2;
    }
  }

  //删除指定id的计划
  void delete(int id) async {
    var index = plans_uncomplete.indexWhere((d) => d.id == id);
    var result = await _planService.delete(id);
    if(result){
      plans_uncomplete.removeAt(index);
      getWindow().alert('删除成功！');
    }
  }

  //更新指定id计划的状态
  void eddStatus(int id, int status) async {
    var index = plans_uncomplete.indexWhere((d) => d.id == id);
    var dl = await _planService.putStatus(id, status);
    if (dl != null && dl.complete == 1) {
      plans_complete.add(dl);
      plans_uncomplete.removeAt(index);
      plans_complete.sort(sortByPlantime);
    }
  }

  //响应复选框checkedChange事件
  void onChecked(int id, bool isChecked) {
    eddStatus(id, isChecked ? 1 : 0);
  }

  //根据计划完成时间排序的函数
  int sortByPlantime(a, b) {
    return a.plantime.millisecondsSinceEpoch
        .compareTo(b.plantime.millisecondsSinceEpoch);
  }

  //跳转
  void onSelect(int id) {
    _gotoDetail(id);
  }

  //跳转到指定id计划详细页
  Future<NavigationResult> _gotoDetail(int id) =>
      _router.navigate(RoutePaths.edit.toUrl(parameters: {'id': '$id'}));
}
