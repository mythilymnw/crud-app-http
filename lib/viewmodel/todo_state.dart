class TodoState {
  final List<String> todos;
  final bool isLoading;

  TodoState({required this.todos, this.isLoading = false});
//copywith->create new state and update safely
  TodoState copyWith({List<String>? todos, bool? isLoading}) {
    return TodoState(
      todos: todos ?? this.todos,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
