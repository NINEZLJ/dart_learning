//chapter9/bin/example_17.dart
void main(){
  var uri = 'https://example.org/api?foo=some message';
  //编码URI
  var encoded = Uri.encodeFull(uri);
  print(encoded);

  //解码URI
  var decoded = Uri.decodeFull(encoded);
  print(decoded);
}