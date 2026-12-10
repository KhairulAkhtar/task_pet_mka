import 'package:flutter/foundation.dart';

import '../const/mock_data/pet_data.dart';
import '../const/mock_data/pet_item_data.dart';
import '../const/mock_data/user_data.dart';
import '../model/pet.dart';
import '../model/pet_item.dart';
import '../model/user_data.dart';

/// Manages the local coin, food, and pet feeding state.
class PetService extends ChangeNotifier {
  PetService()
    : user = UserData.fromJson(Map<String, dynamic>.from(userData)),
      pet = Pet.fromJson(Map<String, dynamic>.from(petData)),
      food = PetItem.fromJson(Map<String, dynamic>.from(petItemData));

  UserData user;
  Pet pet;
  PetItem food;
  bool isLoadingFeedPet = false;
  bool isLoadingBuyFood = false;

  /// Purchases one food item when the user has enough coins.
  Future<bool> buyFood() async {
    isLoadingBuyFood = true;
    notifyListeners();
    // delay to simulate loading
    await Future.delayed(const Duration(seconds: 1));

    final balance = user.coinBalance ?? 0;
    final price = food.price ?? 0;
    if (balance < price) {
      isLoadingBuyFood = false;
      notifyListeners();
      return false;
    }

    user = user.copyWith(
      coinBalance: balance - price,
      foodBalance: (user.foodBalance ?? 0) + 1,
    );
    isLoadingBuyFood = false;
    notifyListeners();
    return true;
  }

  /// Feeds the pet when at least one food item is available.
  Future<bool> feedPet() async {
    isLoadingFeedPet = true;
    notifyListeners();
    // delay to simulate loading
    await Future.delayed(const Duration(seconds: 1));
    final balance = user.foodBalance ?? 0;
    if (balance < 1) {
      isLoadingFeedPet = false;
      notifyListeners();
      return false;
    }

    user = user.copyWith(foodBalance: balance - 1);
    isLoadingFeedPet = false;
    notifyListeners();
    return true;
  }

  /// Adds a coin once for an externally completed task.
  void addCoin() {
    user = user.copyWith(coinBalance: (user.coinBalance ?? 0) + 1);
    notifyListeners();
  }
}
