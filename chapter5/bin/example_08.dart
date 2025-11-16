//chapter5/example_08.dart
void main(){
  for (var i = 0;i < 5;i++){
    //此处i初始值为0，所以使用i+1保证其与实际循环次数一致
    print('第${i+1}次循环。');
  }
}