import 'package:flutter_test/flutter_test.dart';
import 'package:task_pet_mka/model/pet.dart';
import 'package:task_pet_mka/model/pet_item.dart';
import 'package:task_pet_mka/model/todo_list.dart';
import 'package:task_pet_mka/model/user_data.dart';

void main() {
  /// Verifies UserData JSON serialization preserves all fields.
  test('UserData JSON round trip', () {
    const user = UserData(
      id: 'user-1',
      name: 'Khairul',
      coinBalance: 0,
      foodBalance: 0,
    );

    final decoded = UserData.fromJson(user.toJson());

    expect(decoded.id, user.id);
    expect(decoded.name, user.name);
    expect(decoded.coinBalance, user.coinBalance);
    expect(decoded.foodBalance, user.foodBalance);
  });

  /// Verifies TodoList JSON serialization preserves all fields.
  test('TodoList JSON round trip', () {
    const todo = TodoList(
      id: 'todo-1',
      title: 'Open App',
      description:
          'Open the app and tap the checkin button to complete this task.',
      actionTitle: 'Check In',
      actionUrl: null,
      isCompleted: true,
    );

    final decoded = TodoList.fromJson(todo.toJson());

    expect(decoded.id, todo.id);
    expect(decoded.title, todo.title);
    expect(decoded.description, todo.description);
    expect(decoded.actionTitle, todo.actionTitle);
    expect(decoded.actionUrl, todo.actionUrl);
    expect(decoded.isCompleted, todo.isCompleted);
  });

  /// Verifies Pet JSON serialization preserves all fields.
  test('Pet JSON round trip', () {
    const pet = Pet(
      id: 'pet-1',
      name: 'Dash',
      imageUrl: 'assets/dash.png',
      imagePreviewUrl: 'assets/dash_preview.png',
    );

    final decoded = Pet.fromJson(pet.toJson());

    expect(decoded.id, pet.id);
    expect(decoded.name, pet.name);
    expect(decoded.imageUrl, pet.imageUrl);
    expect(decoded.imagePreviewUrl, pet.imagePreviewUrl);
  });

  /// Verifies PetItem JSON serialization preserves all fields.
  test('PetItem JSON round trip', () {
    const item = PetItem(id: 'food-1', name: 'Kibble', price: 2);

    final decoded = PetItem.fromJson(item.toJson());

    expect(decoded.id, item.id);
    expect(decoded.name, item.name);
    expect(decoded.price, item.price);
  });
}
