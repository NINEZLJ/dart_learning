//chapter15/router/lib/src/task/task_service.dart
class Task{
  int id;
  String task;
  Task(this.id,this.task);
}

class TaskService{
  var tasks = [
    Task(5, '业务分析'),
    Task(6, '产品分析'),
    Task(7, '结构设计'),
    Task(8, '视觉设计')
  ];
  List<Task> getAll(){
    return tasks;
  }
  Task getById(int id){
    return tasks.firstWhere((task)=> task.id == id);
  }
}