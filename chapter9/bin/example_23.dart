//chapter9/bin/example_22.dart
import 'dart:convert';
void main(){
  //确保在JSON字符串中使用双引号 （“），不能使用单引号（'）
  var jsonString = '''[{"score": 40},{"score": 80}]''';
  //将json字符串解码为列表
  var scores1 = jsonDecode(jsonString);
  print(scores1 is List);

  var firstScore = scores1[0];
  print(firstScore is Map);
  print(firstScore['score']);

  var scores2 = [
    {'score': 40},
    {'score': 80},
    {'score': 100, 'overtime': true, 'special_guest': null}
  ];
  //将列表scores2编码为json格式字符串
  var jsonText = jsonEncode(scores2);
  print(jsonText);
}