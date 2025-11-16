//chapter7/example_06.dart
void action(){
  try {
    throw FormatException();
  }catch(e){
    //部分处理异常
    print('action()部分处理 ${e.runtimeType}');
    //重新抛出异常
    rethrow;
  }
}
void main(){
  try {
    action();
  } catch (e) {
    print('main()完成处理 ${e.runtimeType}.');
  }
}