//chapter9/bin/example_11.dart
void main(){
  // 提取子字符串
  print('Never odd or even'.substring(6,9));
  var string = 'dartlang';
  print(string.substring(1));
  print(string.substring(1,4));

  // 根据提供的模式分割字符串
  var parts = 'structured web apps'.split(' ');
  print(parts.length);
  print(parts[0]);

  //通过索引获取单个字符
  print('Never odd or even'[0]);

  //将split()与空字符串参数一起使用以获取所有字符的列表, 有利于迭代。
  for (var char in 'hello'.split('')) {
    print(char);
  }

  // 获取字符串中的所有UTF-16代码单元
  var codeUnitList =
  'Never odd or even'.codeUnits.toList();
  print(codeUnitList[0]);
}