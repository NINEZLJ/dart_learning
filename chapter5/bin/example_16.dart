//chapter5/example_16.dart
void main(){
  var  urlString = 'http://dartlang.org';
  //确保网址应该以https开始
  assert(urlString.startsWith('https'));
}