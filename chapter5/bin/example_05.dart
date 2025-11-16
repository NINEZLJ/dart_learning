//chapter5/example_05.dart
void main(){
  var color = 'Red';
  switch(color){
    case 'Green':
      print('color值为Green');
  //执行出错，没有break语句
    case 'Orange':
      print('color值为Orange');
      break;
    case 'Red':
      print('color值为Red');
      break;
    default:
      print('color值未匹配');
  }
}