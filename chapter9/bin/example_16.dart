//chapter9/bin/example_16.dart
void main(){
  //这是一个或多个数字的正则表达式
  var numbers = RegExp(r'\d+');

  var allCharacters = 'llamas live fifteen to twenty years';
  var someDigits = 'llamas live 15 to 20 years';

  //contains()可以使用正则表达式
  print(allCharacters.contains(numbers));
  print(someDigits.contains(numbers));

  //将每个匹配项替换为另一个字符串。
  var exedOut = someDigits.replaceAll(numbers, 'XX');
  print(exedOut);

  //检查一个正则表达式在字符串中是否有匹配项
  print(numbers.hasMatch(someDigits));
  //循环所有匹配项
  for (var match in numbers.allMatches(someDigits)) {
    print(match.group(0));
  }
}