//chapter16/layout_demo/lib/src/persistent_drawer_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
@Component(
    selector: 'persistent-drawer',
    styleUrls: ['package:angular_components/app_layout/layout.scss.css'],
    templateUrl: 'persistent_component.html',
    directives: [
      MaterialButtonComponent,
      MaterialIconComponent,
      MaterialPersistentDrawerDirective,
      DeferredContentDirective,
    ]
)
class PersistentComponent {

}