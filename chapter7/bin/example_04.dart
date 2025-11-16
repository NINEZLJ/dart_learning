//chapter7/example_04.dart
void main(){
  try {
    //抛出异常
    throw Exception;
  }catch (e,s) {
    //捕获异常
    print('异常详情:\n $e');
    print('堆栈跟踪:\n $s');
  }
}