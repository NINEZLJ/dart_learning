//chapter7/example_05.dart
void main(){
  try{
    //抛出异常
    throw IntegerDivisionByZeroException();
  }on FormatException{
    //处理FormatException类型的异常
    print('格式转换异常');
  }on Exception catch(e){
    //处理Exception类型的异常
    print('异常：$e');
  }catch(e){
    //未指定类型 可以处理所有异常
    print('其它异常：$e');
  }
}