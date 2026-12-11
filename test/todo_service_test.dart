import 'package:flutter_test/flutter_test.dart';
import 'package:task_pet_mka/service/pet_service.dart';
import 'package:task_pet_mka/service/todo_service.dart';

void main() {
  /// Verifies completing a task adds one coin.
  test('completeTodo awards one coin', () async {
    final petService = PetService();
    final todoService = TodoService(petService);

    expect(await todoService.completeTodo('todo-1'), isTrue);
    expect(petService.user.coinBalance, 1);
    expect(todoService.todos[0].isCompleted, isTrue);
  });

  /// Verifies the same task cannot award another coin.
  test('completeTodo does not award coins twice', () async {
    final petService = PetService();
    final todoService = TodoService(petService);

    expect(await todoService.completeTodo('todo-1'), isTrue);
    expect(await todoService.completeTodo('todo-1'), isFalse);
    expect(petService.user.coinBalance, 1);
  });

  /// Verifies each of the three mock tasks can be completed once.
  test('each mock task awards one coin', () async {
    final petService = PetService();
    final todoService = TodoService(petService);

    for (final todo in todoService.todos) {
      expect(await todoService.completeTodo(todo.id), isTrue);
    }

    expect(petService.user.coinBalance, 3);
  });
}
