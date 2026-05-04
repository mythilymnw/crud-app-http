import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/todo.dart';
import '../services/todo_service.dart';
import '../services/todo_service_impl.dart';
import 'todo_state.dart';

final todoServiceProvider = Provider<TodoService>((ref) => TodoServiceImpl());

final todoViewModelProvider = StateNotifierProvider<TodoViewModel, TodoState>((
  ref,
) {
  final service = ref.read(todoServiceProvider);
  return TodoViewModel(service);
});

class TodoViewModel extends StateNotifier<TodoState> {
  final TodoService service;

  TodoViewModel(this.service) : super(TodoState(todos: []));

 
  // GET (READ)
  
  Future<void> fetchTodos() async {
    state = state.copyWith(isLoading: true);

    try {
      final data = await service.fetchTodos();

      state = state.copyWith(todos: data, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

 
  // ADD (WRITE)
 
  Future<void> addTodo(Todo todo) async {
    final newTodo = await service.addTodo(todo);

    state = state.copyWith(todos: [...state.todos, newTodo]);
  }

  
  // UPDATE
  
  Future<void> updateTodo(Todo todo) async {
    final updated = await service.updateTodo(todo);

    final updatedList = state.todos.map((t) {
      return t.id == updated.id ? updated : t;
    }).toList();

    state = state.copyWith(todos: updatedList);
  }

  
  // DELETE

  Future<void> deleteTodo(int id) async {
    await service.deleteTodo(id);

    final updatedList = state.todos.where((t) => t.id != id).toList();

    state = state.copyWith(todos: updatedList);
  }
}
