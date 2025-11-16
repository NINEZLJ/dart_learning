//chapter9/example_01.dart
//声明库
library stack;

//声明顶层变量 带下划线代表是库私有的不对外公开
final _contents = [];

//声明顶级函数
//判断堆栈是否为空
bool get isEmpty => _contents.isEmpty;
//获取堆栈的最上面的元素
dynamic get top => isEmpty ? throw '堆栈为空，不能获取元素' : _contents.last;
//弹出元素
dynamic get pop => isEmpty ? throw '堆栈为空，不能弹出元素' : _contents.removeLast();
//推入元素
dynamic push(ele){
  _contents.add(ele);
  return ele;
}

//声明库范围的类
class StackTool{
  //清空堆栈
  void clear(){
    _contents.clear();
    _contents.length;
  }
  //获取堆栈的长度
  int length(){
    return _contents.length;
  }
}

