//chapter5/example_06.dart
void main(){
  var color = 'Orange';
  switch(color){
    case 'Green':
      print('color值为Green');
      break;
    case 'Orange':
      //空语句 贯穿
    case 'Red':
      //color值为Orange和Red都会执行
      print('color值为Red');
      break;
    default:
      print('color值未匹配');
  }
}