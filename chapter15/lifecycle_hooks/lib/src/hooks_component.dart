//chapter15/lifecycle-hooks/lib/src/hooks_component.dart
import 'package:angular/angular.dart';
import 'package:lifecycle_hooks/src/log_service.dart';
import 'package:angular_forms/angular_forms.dart';

@Component(
  selector: 'hooks',
  template:'''
  <p>通过修改属性，触发ngDoCheck、AfterContentChecked和AfterViewChecked</p>
  <input [(ngModel)]="name">''',
  directives: [coreDirectives,formDirectives],
)
class HooksComponent implements
    AfterChanges,
    OnInit,
    DoCheck,
    AfterContentInit,
    AfterContentChecked,
    AfterViewInit,
    AfterViewChecked,
    OnDestroy{
  final LogService _log;
  //输入属性
  @Input()
  String name;
  //记录视图相关的挂钩函数执行次数
  int _afterContentCheckedCounter = 1;
  int _afterViewCheckedCounter = 1;
  int _afterChangesCounter = 1;
  int _doCheckCounter = 1;
  //构造函数
  HooksComponent(this._log){
    _log.log('HooksComponent 构造函数');
  }

  @override
  void ngAfterChanges() {
    _log.log('HooksComponent ngAfterChanges (${_afterChangesCounter++})');
  }

  @override
  void ngAfterContentChecked() {
    _log.log('HooksComponent ngAfterContentChecked(${_afterContentCheckedCounter++})');
  }

  @override
  void ngAfterContentInit() {
    _log.log('HooksComponent ngAfterContentInit');
  }

  @override
  void ngAfterViewChecked() {
    _log.log('HooksComponent ngAfterViewChecked(${_afterViewCheckedCounter++})');
  }

  @override
  void ngAfterViewInit() {
    _log.log('HooksComponent ngAfterViewInit');
  }

  @override
  void ngDoCheck() {
    _log.log('HooksComponent ngDoCheck(${_doCheckCounter++})');
  }

  @override
  void ngOnDestroy() {
    _log.log('HooksComponent ngOnDestroy');
  }

  @override
  void ngOnInit() {
    _log.log('HooksComponent ngOnInit');
  }
}