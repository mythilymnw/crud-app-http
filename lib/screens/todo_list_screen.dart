import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/todo_viewmodel.dart';
import '../model/todo.dart';

class TodoListScreen extends ConsumerStatefulWidget {
  const TodoListScreen({super.key});

  @override
  ConsumerState<TodoListScreen> createState() =>
      _TodoListScreenState();
}

class _TodoListScreenState
    extends ConsumerState<TodoListScreen> {

  @override
  void initState() {
    super.initState();

    // Fetch todos when screen loads
    Future.microtask(() {
      ref.read(todoViewModelProvider.notifier).fetchTodos();
    });
  }

  @override
  Widget build(BuildContext context) {
    // WATCH → UI rebuild when state changes
    final state = ref.watch(todoViewModelProvider);

    // Loading
    if (state.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Todo App")),

      // Todo List
      body: ListView.builder(
        itemCount: state.todos.length,
        itemBuilder: (context, index) {
          final todo = state.todos[index];

          return ListTile(
            title: Text(todo.title),

            leading: Icon(
              todo.completed
                  ? Icons.check_circle
                  : Icons.circle_outlined,
              color:
                  todo.completed ? Colors.green : Colors.grey,
            ),

            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [

                // DELETE
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    ref
                        .read(todoViewModelProvider.notifier)
                        .deleteTodo(todo.id!);
                  },
                ),

                // TOGGLE COMPLETE (UPDATE)
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    ref
                        .read(todoViewModelProvider.notifier)
                        .updateTodo(
                          Todo((b) => b
                            ..id = todo.id
                            ..title = todo.title
                            ..completed = !todo.completed),
                        );
                  },
                ),
              ],
            ),
          );
        },
      ),

      // ADD TODO
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(todoViewModelProvider.notifier).addTodo(
                Todo((b) => b
                  ..title = "New Todo"
                  ..completed = false),
              );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}