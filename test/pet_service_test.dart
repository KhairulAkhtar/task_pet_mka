import 'package:flutter_test/flutter_test.dart';
import 'package:task_pet_mka/service/pet_service.dart';

void main() {
  /// Verifies food cannot be bought with fewer than two coins.
  test('buyFood returns false when coins are insufficient', () {
    final service = PetService();

    expect(service.buyFood(), isFalse);
    expect(service.user.coinBalance, 0);
    expect(service.user.foodBalance, 0);
  });

  /// Verifies buying food spends two coins and adds one food.
  test('buyFood spends coins and adds food', () {
    final service = PetService();
    service.addCoin();
    service.addCoin();

    expect(service.buyFood(), isTrue);
    expect(service.user.coinBalance, 0);
    expect(service.user.foodBalance, 1);
  });

  /// Verifies feeding cannot occur without food.
  test('feedPet returns false without food', () {
    final service = PetService();

    expect(service.feedPet(), isFalse);
  });

  /// Verifies feeding consumes exactly one food.
  test('feedPet consumes one food', () {
    final service = PetService();
    service.addCoin();
    service.addCoin();
    service.buyFood();

    expect(service.feedPet(), isTrue);
    expect(service.user.foodBalance, 0);
  });
}
