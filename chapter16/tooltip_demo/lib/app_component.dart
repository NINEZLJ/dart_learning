//chapter16/tooltip_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [popupBindings,materialTooltipBindings],
  directives: [
    MaterialTooltipDirective,
    MaterialPaperTooltipComponent,
    ClickableTooltipTargetDirective,
    MaterialIconTooltipComponent,
    MaterialIconComponent],
)
class AppComponent {}
