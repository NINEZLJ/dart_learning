//chapter9/bin/example_19.dart
void main(){
  //解析URIs
  var uri =Uri.parse('https://example.org:8080/foo/bar#frag');
  //访问各个组件
  print(uri.scheme);
  print(uri.host);
  print(uri.path);
  print(uri.fragment);
  print(uri.origin);
}