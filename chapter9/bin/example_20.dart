//chapter9/bin/example_20.dart
void main(){
  //构建URI
  var uri = Uri(
      scheme: 'https',
      host: 'example.org',
      path: '/foo/bar',
      fragment: 'frag');
  print(uri);
}