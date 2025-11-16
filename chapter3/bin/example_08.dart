//chapter3/example_08.dart
void main(){
  var list = ['apples', 'bananas', 'oranges'];
  //向forEach函数提供匿名函数
  list.forEach((item){
    print('${list.indexOf(item)}: $item');
  });
}
