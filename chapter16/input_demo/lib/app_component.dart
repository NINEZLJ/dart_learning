//chapter16/input_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/utils/browser/dom_service/angular_2.dart';
import 'package:angular_components/utils/browser/window/module.dart';
import 'package:angular_forms/angular_forms.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [DomService,windowBindings],
  directives: [
    formDirectives,
    materialInputDirectives,
    MaterialMultilineInputComponent],
)
class AppComponent {
  //初始化输入框文本
  String  textValue = 'Text value';
}
