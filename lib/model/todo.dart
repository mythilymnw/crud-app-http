import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'dart:convert';
import 'serializers.dart';
part 'todo.g.dart';
abstract class Todo implements Built<Todo, TodoBuilder> {
  //fields
  int? get id;
  String get title;
  bool get is_Completed;
  Todo._();
  factory Todo([void Function(TodoBuilder) updates]) = _$Todo;
  //serializer
static Serializer<Todo> get serializer => _$todoSerializer;
// DESERIALIZE (JSON → Object)
 static Todo fromJson(Map<String, dynamic> json) {
    return serializers.deserializeWith(Todo.serializer, json)!;
  }
// SERIALIZE (Object → JSON)
  Map<String, dynamic> toJson() {
    return serializers.serializeWith(Todo.serializer, this)
        as Map<String, dynamic>;
  }

  
  // STRING JSON SUPPORT 
  
  static Todo fromJsonString(String source) {
    return fromJson(jsonDecode(source));
  }

  String toJsonString() {
    return jsonEncode(toJson());
  }
}