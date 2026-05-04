import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/todo.dart';
import '../models/serializers.dart';
import 'todo_service.dart';

class TodoServiceImpl implements TodoService {
  final String baseUrl = "https://jsonplaceholder.typicode.com/todos";

  
  // GET
 
  @override
  Future<List<Todo>> fetchTodos() async {
    final response = await http.get(Uri.parse(baseUrl));

    final List data = jsonDecode(response.body);

    return data
        .map((json) =>
            serializers.deserializeWith(Todo.serializer, json)!)
        .toList();
  }

  
  // POST-add
  
  @override
  Future<Todo> addTodo(Todo todo) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(
        serializers.serializeWith(Todo.serializer, todo),
      ),
    );

    return serializers.deserializeWith(
      Todo.serializer,
      jsonDecode(response.body),
    )!;
  }


  // PUT-update

  @override
  Future<Todo> updateTodo(Todo todo) async {
    final response = await http.put(
      Uri.parse("$baseUrl/${todo.id}"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(
        serializers.serializeWith(Todo.serializer, todo),
      ),
    );

    return serializers.deserializeWith(
      Todo.serializer,
      jsonDecode(response.body),
    )!;
  }


  // DELETE
  
  @override
  Future<void> deleteTodo(int id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}