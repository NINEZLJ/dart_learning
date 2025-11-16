//chapter17/deadline_server/bin/service.dart
import 'entity.dart';
import 'utils/dbconn.dart';

class PlanService {
  //创建新计划
  Future<int> create(Plan plan) async {
    var conn = await Db.conn();
    try {
      var result = await conn.query(
          'insert into plan(title,remarks,plantime,theme) '
          'values(?,?,?,?)',
          [plan.title, plan.remarks, plan.plantime, plan.theme]);
      //创建成功 返回插入id
      if (result.affectedRows > 0) {
        return result.insertId;
      }
      //创建失败 返回0
      return 0;
    } catch (e) {
      rethrow;
    } finally {
      await conn.close();
    }
  }

  //获取所有计划
  Future<List<Map>> getALL() async {
    var conn = await Db.conn();
    var list = <Map>[];
    try {
      var result = await conn.query('select * from plan');
      result.forEach((row) {
        //修正mysql1包对于UTC时间的解析BUG
        row.fields.update('plantime', (item) {
          if (item == null) return null;
          return DateTime.parse(item.toLocal().toIso8601String() + 'Z');
        });
        row.fields.update('endtime', (item) {
          if (item == null) return null;
          return DateTime.parse(item.toLocal().toIso8601String() + 'Z');
        });
        //将单行数据添加到List集合
        list.add(row.fields);
      });
      //返回所有数据
      return list;
    } catch (e) {
      rethrow;
    } finally {
      await conn.close();
    }
  }

  //获取指定id的计划信息
  Future<Map<String, dynamic>> getById(int id) async {
    var conn = await Db.conn();
    try {
      var result = await conn.query('select * from plan where id=?', [id]);
      //结果不为空 返回单条数据
      if (result.isNotEmpty) return result.single.fields;
      //否则 返回null
      return null;
    } catch (e) {
      rethrow;
    } finally {
      await conn.close();
    }
  }

  //更新指定id的计划信息
  Future<bool> update(Plan plan) async {
    var conn = await Db.conn();
    try {
      var result = await conn.query(
          'update plan set title=?,remarks=?,plantime=?,theme=? where id=?',
          [plan.title, plan.remarks, plan.plantime, plan.theme, plan.id]);
      //更新成功 返回true
      if (result.affectedRows > 0) return true;
      //更新失败 返回false
      return false;
    } catch (e) {
      rethrow;
    } finally {
      await conn.close();
    }
  }

  //更新指定id的计划信息的状态
  Future<bool> updateStatus(int id, int complete) async {
    var conn = await Db.conn();
    try {
      var endtime;
      if (complete == 1) {
        //完成状态时确定实际完成时间
        endtime = DateTime.now().toUtc();
      }
      var result = await conn.query(
          'update plan set endtime=?,complete=? where id=?',
          [endtime, complete, id]);
      //更新成功 返回true
      if (result.affectedRows > 0) return true;
      //更新失败 返回false
      return false;
    } catch (e) {
      rethrow;
    } finally {
      await conn.close();
    }
  }

  //更新指定id删除计划
  Future<bool> delete(int id) async {
    var conn = await Db.conn();
    try {
      var result = await conn.query(
          'delete from plan where id=?',[id]);
      //删除成功 返回true
      if (result.affectedRows > 0) return true;
      //删除失败 返回false
      return false;
    } catch (e) {
      rethrow;
    } finally {
      await conn.close();
    }
  }

}
