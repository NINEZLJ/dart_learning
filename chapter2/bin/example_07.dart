//chapter2/example_07.dart
void main(){
  //使用单引号创建字符串
  var  s1 = 'Today is sunny';
  //使用双引号创建的字符串
  var  s2 = "Today is sunny";
  print('字符串s1：$s1');
  print('字符串s2：$s2');

  //使用三重单引号创建多行字符串
  var  s3 = '''Today
            is
            sunny''';
  //使用三重双引号创建多行字符串
  var  s4 = """Today
            is
            sunny""";
  print('字符串s3：$s3');
  print('字符串s4：$s4');

  var  pi = 3.14;
  var  r = 6;
  var  s = 'QianSuiSui is a cat';
//插值表达式
  print('字符串s：$s');
  print('圆的周长L：${2*pi*r}');

//将相邻字符串拼接在一起
  var  s5 = 'Today '
            'is '
            'sunny';
//通过使用+运算符将字符串拼接在一起
  var  s6 = 'Today ' + 'is ' + 'sunny';
  print('字符串s5：$s5');
  print('字符串s6：$s6');
}