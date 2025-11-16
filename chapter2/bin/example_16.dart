//chapter2/example_16.dart
void main() {
  //创建符文字符串
  var clapping = '\u{1f44f}';
  //打印符文
  print(clapping);
  //返回此字符串的UTF-16代码单元
  print(clapping.codeUnits);
  //返回此字符串的Unicode代码点
  print(clapping.runes.toList());
  //构建Runes对象
  Runes input = Runes(
      '\u2665  \u{1f605}  \u{1f60e}  \u{1f47b}  \u{1f596}  \u{1f44d}');
  //将Runes对象转换为String并打印
  print(String.fromCharCodes(input));
}
