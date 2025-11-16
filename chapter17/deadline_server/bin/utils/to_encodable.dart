//chapter17/deadline_server/bin/utils/to_encodable.dart
dynamic myEncode(dynamic item){
  if(item is DateTime){
    return item.toLocal().toIso8601String();
  }
  return item;
}