//chapter5/example_07.dart
void main(){
  var color = 'Green';
  switch(color){
    case 'Green':
      print('color值为Green');
      //继续执行标签为red的case子句
      continue red;
    case 'Orange':
      print('color值为Orange');
      break;
    //标签red，它代表了case值为Red的子句
    red:
    case 'Red':
      //color值为Green和Red都会执行
      print('color值为Red');
      break;
    default:
      print('color值未匹配');
  }
}