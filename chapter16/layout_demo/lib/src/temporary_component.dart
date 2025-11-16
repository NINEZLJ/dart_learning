//chapter16/layout_demo/lib/src/temporary_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';

@Component(
    selector: 'temporary-drawer',
    styleUrls: ['package:angular_components/app_layout/layout.scss.css'],
    templateUrl: 'temporary_component.html',
    directives: [
      MaterialButtonComponent,
      MaterialIconComponent,
      MaterialTemporaryDrawerComponent
    ]
)
class TemporaryComponent {

}