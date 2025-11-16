//chapter17/deadline_server/bin/utils/dbconn.dart
import 'package:mysql1/mysql1.dart';

class Db{
  //返回数据库连接对象MySqlConnection
  static Future<MySqlConnection> conn()async{
    //数据库连接配置
    var settings = ConnectionSettings(
         host: '120.79.227.35',
         port: 3306,
         user: 'root',
         password: 'rootflzx3QC',
         db: 'deadline'
     );
     var conn = await MySqlConnection.connect(settings);
     return  conn;
  }
}
