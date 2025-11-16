//chapter16/progress_demo/lib/app_component.dart
import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  directives: [
    MaterialProgressComponent,
    MaterialButtonComponent],
)
class AppComponent {
   //设置默认进度值
   int progress = 32;
   //追加进度
   void addProgress(){
     progress++;
   }
}
