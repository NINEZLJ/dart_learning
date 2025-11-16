//chapter5/example_14.dart
void main(){
  for (var i = 0; i < 10; i++) {
    if(i==5) continue;
    //此处i初始值为0，所以使用i+1保证其与实际循环次数一致
    print('第${i+1}次循环。');
  }
}