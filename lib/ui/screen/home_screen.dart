import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:task_pet_mka/const/colour.dart';
import 'package:task_pet_mka/helper/text_style_extension.dart';
import 'package:task_pet_mka/ui/widget/balance_card.dart';
import 'package:task_pet_mka/ui/widget/base_button.dart';

import '../../helper/context_extension.dart';
import '../../service/pet_service.dart';
import '../../service/todo_service.dart';
import '../widget/todo_card.dart';

/// Displays the pet, local balances, and pet actions.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Task Pet',
          style: TextStyle(color: Colour.white).titleBold(),
        ),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Consumer<PetService>(
        builder: (context, service, child) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // balance display
                  Row(
                    children: [
                      Expanded(
                        child: BalanceCard(
                          icon: Icons.monetization_on,
                          label: 'Coins',
                          value: service.user.coinBalance ?? 0,
                          color: Colors.amber,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: BalanceCard(
                          icon: Icons.restaurant,
                          label: 'Food',
                          value: service.user.foodBalance ?? 0,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // pet display and actions
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(20.r),
                      child: Column(
                        children: [
                          Text(
                            service.pet.name ?? 'My Pet',
                            style: TextStyle().titleBold(),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.asset(
                              'assets/dash.png',
                              width: 120.w,
                              height: 120.h,
                              fit: BoxFit.contain,
                            ),
                          ),
                          BaseButton(
                            onPressed: () async {
                              final fed = await service.feedPet();
                              if (context.mounted) {
                                await context.showResultBottomSheet(
                                  isSuccess: fed,
                                  message: fed
                                      ? 'Fed ${service.pet.name ?? 'pet'}!'
                                      : 'You need at least 1 food item.',
                                );
                              }
                            },
                            icon: const Icon(
                              Icons.restaurant,
                              color: Colour.white,
                            ),
                            isLoading: service.isLoadingFeedPet,
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.primary,
                            child: Text(
                              'Feed Pet',
                              style: TextStyle(
                                color: Colour.white,
                              ).labelNormal(),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          BaseButton(
                            onPressed: () async {
                              final purchased = await service.buyFood();
                              if (context.mounted) {
                                await context.showResultBottomSheet(
                                  isSuccess: purchased,
                                  message: purchased
                                      ? 'Bought 1 ${service.food.name ?? 'food'}!'
                                      : 'You need ${service.food.price ?? 0} coins.',
                                );
                              }
                            },
                            isLoading: service.isLoadingBuyFood,
                            icon: const Icon(Icons.shopping_cart),
                            child: Text(
                              'Buy ${service.food.name ?? 'Food'} (${service.food.price ?? 0} coins)',
                              style: TextStyle().labelNormal(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text('Your Tasks', style: TextStyle().titleBold()),
                  Text(
                    'Earn coins by completing tasks!',
                    style: TextStyle().tooltipSmallLight(),
                  ),
                  SizedBox(height: 14.h),
                  Consumer<TodoService>(
                    builder: (context, todoService, child) {
                      return Column(
                        children: todoService.todos.map((todo) {
                          return TodoCard(
                            todo: todo,
                            onAction: () async {
                              final completed = await todoService.completeTodo(
                                todo.id,
                              );
                              if (completed && context.mounted) {
                                await context.showResultBottomSheet(
                                  isSuccess: true,
                                  message: 'Task completed! +1 coin',
                                );
                              }
                            },
                          );
                        }).toList(),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
