//chapter5/example_03.dart
void main(){
  var  x = true,y = 10;
  if(!x){
    //条件!x为假 if语句块不会执行
    print('条件x为$x');
  }else if(y<=10){
    //条件y<=10为真 else if语句块得到执行。
    print('条件y<=10为${y<=10}');
  }else{
    //当所有条件都为假时 else语句块才会执行
    print('else  !x：${!x}。');
  }
}