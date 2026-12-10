import 'package:flutter/foundation.dart';

import '../const/mock_data/todo_data.dart';
import '../model/todo_list.dart';
import 'pet_service.dart';

/// Manages task completion and coin rewards.
class TodoService extends ChangeNotifier {
  TodoService(this.petService)
    : todos = todoData
          .map((item) => TodoList.fromJson(Map<String, dynamic>.from(item)))
          .toList();

  final PetService petService;
  final List<TodoList> todos;

  /// Completes a task once and awards exactly one coin.
  bool completeTodo(String todoId) {
    final index = todos.indexWhere((todo) => todo.id == todoId);
    if (index == -1 || todos[index].isCompleted == true) {
      return false;
    }

    todos[index] = todos[index].copyWith(isCompleted: true);
    petService.addCoin();
    notifyListeners();
    return true;
  }
}
