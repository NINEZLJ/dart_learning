//chapter5/example_13.dart
void main(){
  var  i=0,x=10;
  while(i<x){
    print('第${i+1}次while循环。');
    if(i==5){
      //当循环变量i等于5时跳出for循环
      break;
    }
    //影响条件表达式并使其趋于假的语句
    i++;
  }
}