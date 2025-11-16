//chapter8/example_01.dart
void main(){
  //通过字面量构建泛型
  //创建List<String>的实例
  var names = <String>['Seth','Kathy','Lars'];
  //创建Set<String>的实例
  var uniqueNames = <String>{'Seth','Kathy','Lars'};
  //创建Map<String,String>的实例
  var website = <String, String>{
    'qq.com': '腾讯QQ',
    'aliyun.com': '阿里云',
    'toutiao.com': '头条新闻'
  };

  //通过构造函数构建泛型
  //创建List<String>的实例
  var values = List<String>();
  //创建Set<String>的实例
  var setValues = Set<String>();
  //创建Map<String,String>的实例
  var mapValues = Map<String,String>();

  //测试泛型
  print(names is List<String>);
  print(uniqueNames is Set<String>);
  print(website is Map<String,String>);
}

