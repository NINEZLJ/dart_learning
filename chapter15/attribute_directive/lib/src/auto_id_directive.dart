//chapter15/attribute_directive/lib/src/auto_id_directive.dart
import 'dart:html';
import 'package:angular/angular.dart';
//计数变量
int _id = 0;
//在顶层函数上使用属性指令注解
//注入宿主元素，并注入宿主属性auto-id的值
@Directive(selector:'[auto-id]')
void autoIdDirective(Element el,@Attribute('auto-id') String prefix){
  //以auto-id属性的值为前缀加计数变量_id的值
  //为宿主元素的id属性赋值
  el.id = '$prefix${_id++}';
}