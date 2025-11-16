//chapter5/example_01.dart
void main(){
  var  x = true,y = 10;
  if(x){
    //此处x为真 语句体得到执行
    print('条件x为$x');
  }
  if(!x){
    //此处!x为假 语句体不会得到执行
    print('条件!x为$x，if语句体得到执行。');
  }
  //此处省略大括号
  if(y<=10)
    //条件y<=10为真 语句体得到执行。
    print('条件y<=10为${y<=10}');
}