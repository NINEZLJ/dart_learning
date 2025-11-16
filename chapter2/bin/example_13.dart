//chapter2/example_13.dart
void main(){
//键和值都是String类型
  var  gifts = {
    //Key:Value
    'first':'partridge',
    'second':'turtledoves',
    'fifth':'golden rings'
  };
//键是int型 值是字符串型
  var  nobleGases = {
    2:'helium',
    10:'neon',
    18:'argon',
  };
  //用构造函数Map()构建Map对象
  var gifts1 = Map();
  gifts['first'] = 'partridge';
  gifts['second'] = 'turtledoves';
  gifts['fifth'] = 'golden rings';

  var nobleGases1 = Map();
  nobleGases[2] = 'helium';
  nobleGases[10] = 'neon';
  nobleGases[18] = 'argon';
}