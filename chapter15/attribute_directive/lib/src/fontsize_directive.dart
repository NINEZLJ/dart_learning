//chapter15/attribute_directive/lib/src/fontsize_directive.dart
import 'dart:html';
import 'package:angular/angular.dart';
//指令注解
//selector为属性选择器
@Directive(selector: '[myFontsize]')
class FontsizeDirective {
  //缓存宿主元素对象
  Element _el;
  //缓存宿主元素初始字体尺寸
  String _size;

  //输入属性
  @Input('myFontsize')
  String fontsize;

  //指令的构造函数
  //传入元素对象
  FontsizeDirective(Element el) {
    _el = el;
    _size = _el.style.fontSize;
  }
  //辅助方法
  _fontsize([String size]){
    //若提供参数size则应用该值，否则使用初始字体尺寸
    _el.style.fontSize = size ?? _size;
  }
  //监听宿主元素的鼠标移入事件
  @HostListener('mouseenter')
  void onMouseEnter() {
    //若fontsize不为空则使用该值，否则使用24px
    _fontsize(fontsize ?? '24px');
  }

  //监听宿主元素的鼠标移出事件
  @HostListener('mouseleave')
  void onMouseLeave() {
    _fontsize();
  }
}
