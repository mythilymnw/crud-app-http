import '../models/todo.dart';

abstract class TodoService {
  Future<List<Todo>> fetchTodos();

  Future<Todo> addTodo(Todo todo);

  Future<Todo> updateTodo(Todo todo);

  Future<void> deleteTodo(int id);
}
