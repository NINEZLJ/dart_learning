//chapter12/bin/example_06.dart
//声明函数别名 且可提供泛型参数
typedef Compare<T> = int Function(T a, T b);

int sort(int a, int b) => a - b;

void main() {
  //判断sort是否是Compare<int>类型的函数
  print(sort is Compare<int>);
}