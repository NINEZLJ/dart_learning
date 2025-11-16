//chapter12/bin/example_09.dart
void main(){
  //打印当前时间
  print(DateTime.now());
  /*
  * 打印当前时间
  * 使用UTC时区
  * */
  print(DateTime.now().toUtc());

}
///连接MySql数据库配置类
class ConnectionSettings{
  //...
}
///连接MySql数据库的类
class MySqlConnection{
  ///关闭数据库连接
  Future close(){
    //...
  }
  ///连接给定端口上的MySql服务器
  ///[ConnectionSettings]类包含用户名、密码、数据库等信息
  static Future<MySqlConnection> connect(ConnectionSettings c) async{
    //...
  }
  ///为[values]中每组sql参数执行多次[sql]语句
  Future<List<Object>> queryMultiString(String sql,Iterable<List<Object>> values){
    //...
  }
}