//chapter17/deadline_server/bin/mysql1_test.dart
import 'package:mysql1/mysql1.dart';

void main() async{
  //数据库连接配置
  var settings = ConnectionSettings(
      host: '120.79.227.35',
      port: 3306,
      user: 'root',
      password: 'rootflzx3QC',
      db: 'deadline'
  );
  //返回数据库连接对象
  var  conn = await MySqlConnection.connect(settings);
  //存储当前时间
  var datetime = DateTime.now().toUtc();
  //插入数据
  var result1 = await conn.query('insert into plan(title,remarks,plantime) values(?,?,?)',
      ['新计划','备注信息',datetime]);
  //批量插入数据
  var result2 = await conn.queryMulti('insert into plan(title,remarks,plantime) values(?,?,?)',
      [
        ['新计划1','备注信息1',datetime],
        ['新计划2','备注信息2',datetime],
        ['新计划3','备注信息3',datetime]
      ]
  );

  //result1是Results类型的数据
  print('受影响的行:${result1.affectedRows}');
  print('自增长列返回的id:${result1.insertId}');

  //查询数据
  var result3 = await conn.query('select * from plan');

  print('返回数据中包含表的字段:${result3.fields}');
  print('返回数据中包含的条数:${result3.length}');

  //result3是List<Results>类型的数据
  result3.forEach((row){
    //打印由字段和值组成的Map
    print(row.fields);
    //打印值组成的List
    print(row.values);
  });
}
