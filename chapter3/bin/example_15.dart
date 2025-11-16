//chapter3/example_15.dart
void main(){
  //定义printProgress函数 将回调函数callback作为可选参数
  void printProgress({Function(int) callback}){
    for (int progress = 0; progress <= 10; progress++){
      //判断回调函数是否为空
      if(callback!=null){
        //若提供则调用回调函数并传递循环变量progress
        callback(progress);
      }
    }
  }
  //调用printProgress函数 并提供匿名回调函数
  printProgress(callback: (int progress){
    print('打印进度 : $progress%');
  });
}