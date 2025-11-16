//chapter15/router/lib/src/task/task_home_component.dart
import 'package:angular/angular.dart';
import 'package:angular_router/angular_router.dart';

@Component(
  selector: 'task-home',
  template: '''
  <div>
    任务中心 
  </div>
  ''',
  directives: [coreDirectives],
)
class TaskHomeComponent with CanReuse implements CanActivate,CanDeactivate,CanNavigate,OnActivate,OnDeactivate {

  //在路由激活组件时调用
  @override
  void onActivate(RouterState previous, RouterState current) {
    //常用于初始化数据
    print('TaskHomeComponent: onActivate: ${previous?.toUrl()} -> ${current?.toUrl()}');
  }

  //在路由停用组件之前调用
  @override
  void onDeactivate(RouterState current, RouterState next) {
    //常用于停用组件实例前处理必须完成的任务
    print('TaskHomeComponent: onDeactivate: ${current?.toUrl()} -> ${next?.toUrl()}');
  }

  //允许有条件地激活新路由
  @override
  Future<bool> canActivate(RouterState current, RouterState next) async{
    print('TaskHomeComponent: canActivate: ${current?.toUrl()} -> ${next?.toUrl()}');
    //实际使用中需根据条件控制是否允许激活当前路由
    //这里没有添加控制条件 直接返回true 表示允许
    return true;
  }

  //允许有条件地停用路由
  @override
  Future<bool> canDeactivate(RouterState current, RouterState next) async{
    print('TaskHomeComponent: canDeactivate: ${current?.toUrl()} -> ${next?.toUrl()}');
    //实际使用中需根据条件控制是否允许停用当前路由
    //这里没有添加控制条件 直接返回true 表示允许
    return true;
  }

  //允许有条件地阻止导航
  @override
  Future<bool> canNavigate() async{
    print('TaskHomeComponent: canNavigate');
    //实际使用中需根据条件控制是否允许导航
    //这里没有添加控制条件 直接返回true 表示允许
    return true;
  }

  //允许重用现有的组件实例
  @override
  Future<bool> canReuse(RouterState current, RouterState next) async{
    print('TaskHomeComponent: canReuse: ${current?.toUrl()} -> ${next?.toUrl()}');
    //实际使用中需根据条件控制是否允许重用此组件实例
    //这里没有添加控制条件 直接返回true 表示允许
    return true;
  }
}