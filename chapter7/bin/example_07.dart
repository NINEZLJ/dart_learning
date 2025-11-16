//chapter7/example_07.dart
void main(){
  try {
    //此处抛出异常
    throw Exception();
  }finally{
    //始终会得到执行
    print('finally语句块');
  }
}