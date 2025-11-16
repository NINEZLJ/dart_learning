import 'package:angular/angular.dart';
import 'package:angular_components/angular_components.dart';
import 'package:angular_components/model/menu/menu.dart';
@Component(
  selector: 'my-app',
  styleUrls: ['app_component.css'],
  templateUrl: 'app_component.html',
  providers: [popupBindings],
  directives: [MaterialMenuComponent],
)
class AppComponent {
   MenuModel<MenuItem> basicMenu;
   MenuModel<MenuItem> menuIcon;
   MenuModel<MenuItem> nestedMenu;
  static var basicMenuModel = MenuModel<MenuItem>([
    MenuItemGroup<MenuItem>([
      MenuItem('打开'),
      MenuItem('新建'),
      MenuItem('设置'),
      MenuItem('关闭')
    ])
  ]);
  //嵌套菜单
   static var nestedMenuModel = MenuModel<MenuItem>([
     MenuItemGroup<MenuItem>([
       MenuItem('项目',subMenu: basicMenuModel),
       MenuItem('系统',
           subMenu: MenuModel<MenuItem>([
             MenuItemGroup<MenuItem>([
               MenuItem('显示'),
               MenuItem('声音'),
               MenuItem('通知'),
             ])
           ])
       ),
       MenuItem('导出'),
       MenuItem('退出')
     ])
   ]);
 AppComponent(){
   basicMenu = basicMenuModel;
   menuIcon = MenuModel<MenuItem>(basicMenuModel.itemGroups,icon:Icon('menu'));
   nestedMenu = nestedMenuModel;
 }
}
