//chapter9/bin/example_14.dart
void main(){
  var greetingTemplate = 'Hello, NAME!';
  var greeting =
  greetingTemplate.replaceAll(RegExp('NAME'), 'Bob');
  //greetingTemplate没有改变
  print(greetingTemplate);
  //greeting是替换过后的结果
  print(greeting);
}