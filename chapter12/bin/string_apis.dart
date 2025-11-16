//对内置类型String进行扩展
extension parsingString on String {
  int parseInt() {
    //在解析的值的基础上加一
    return int.parse(this)+1;
  }
  String doubleIt(){
    //复写原值
    return this+this;
  }
}