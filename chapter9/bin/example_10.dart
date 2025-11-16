//chapter9/bin/example_10.dart
void main(){
  'Dart'.endsWith('t');

  var str1 = 'Dart strings';
  str1.contains('D');
  str1.contains(new RegExp(r'[A-Z]'));
  str1.contains('X', 1);
  str1.contains(new RegExp(r'[A-Z]'), 1);

  var str2 = 'Dartisans';
  str2.indexOf('art');
  str2.indexOf(new RegExp(r'[A-Z][a-z]'));

  var str3 = 'Dartisans';
  str3.lastIndexOf('a');
  str3.lastIndexOf(new RegExp(r'a(r|n)'));

  var str4 = 'Dart';
  str4.startsWith('D');
  str4.startsWith(new RegExp(r'[A-Z][a-z]'));
}