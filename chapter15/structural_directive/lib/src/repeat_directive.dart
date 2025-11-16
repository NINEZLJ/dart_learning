//chapter15/structural_directive/lib/src/repeat_directive.dart
import 'package:angular/angular.dart';

@Directive(selector: '[myRepeat]')
class RepeatDirective{
  //嵌入式模板
  TemplateRef _templateRef;
  //视图容器
  ViewContainerRef _viewContainer;
  //注入视图容器和嵌入式模板
  RepeatDirective(this._templateRef, this._viewContainer);
  //声明输入属性并接收一个int类型的参数
  //该参数表示在视图容器中重复嵌入式模板的次数
  @Input()
  set myRepeat(int times){
    if(times>0){
      for(int i = 0; i < times; i++){
        //向视图容器插入嵌入式模板
        _viewContainer.insertEmbeddedView(_templateRef, i);
      }
    }
  }
}