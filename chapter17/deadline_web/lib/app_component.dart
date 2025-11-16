//chapter17/deadline_web/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_router/angular_router.dart';
import 'package:angular_components/angular_components.dart';
import 'src/routes.dart';

@Component(
  selector: 'my-app',
  styleUrls: ['package:angular_components/app_layout/layout.scss.css','app_component.css'],
  templateUrl: 'app_component.html',
  providers: [routerProviders],
  directives: [
    routerDirectives,
    MaterialPersistentDrawerDirective,
    MaterialToggleComponent,
    MaterialIconComponent,
    MaterialButtonComponent,
    MaterialListComponent,
    MaterialListItemComponent,
    ],
  exports: [RoutePaths,Routes],
)
class AppComponent{}
