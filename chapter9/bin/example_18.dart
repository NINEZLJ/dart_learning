//chapter9/bin/example_18.dart
void main(){
  var uri = 'https://example.org/api?foo=some message';
  //编码URI及组件
  var encoded = Uri.encodeComponent(uri);
  print(encoded);

  //解码URI及组件
  var decoded = Uri.decodeComponent(encoded);
  print(uri);
}