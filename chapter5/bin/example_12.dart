//chapter5/example_12.dart
void main(){
  var  i=0,x=10;
  do{
    print('第${i+1}次do while循环。');
    //影响条件并使其趋于假的语句
    i++;
  }while(i<x);
}