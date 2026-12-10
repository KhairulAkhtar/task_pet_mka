import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_pet_mka/ui/widget/base_button.dart';

import '../../service/pet_service.dart';
import '../../service/todo_service.dart';
import '../widget/todo_card.dart';

/// Displays the pet, local balances, and pet actions.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task Pet'), centerTitle: true),
      body: Consumer<PetService>(
        builder: (context, service, child) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _BalanceCard(
                          icon: Icons.monetization_on,
                          label: 'Coins',
                          value: service.user.coinBalance ?? 0,
                          color: Colors.amber,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _BalanceCard(
                          icon: Icons.restaurant,
                          label: 'Food',
                          value: service.user.foodBalance ?? 0,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                            service.pet.name ?? 'My Pet',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 16),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.asset(
                              'assets/dash.png',
                              width: 180,
                              height: 180,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 20),
                          BaseButton(
                            onPressed: () async {
                              final fed = await service.feedPet();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      fed
                                          ? 'Fed ${service.pet.name ?? 'pet'}!'
                                          : 'You need at least 1 food item.',
                                    ),
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.restaurant),
                            isLoading: service.isLoadingFeedPet,
                            child: const Text('Feed Pet'),
                          ),
                          const SizedBox(height: 12),
                          BaseButton(
                            onPressed: () async {
                              final purchased = await service.buyFood();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      purchased
                                          ? 'Bought 1 ${service.food.name ?? 'food'}!'
                                          : 'You need ${service.food.price ?? 0} coins.',
                                    ),
                                  ),
                                );
                              }
                            },
                            isLoading: service.isLoadingBuyFood,
                            icon: const Icon(Icons.shopping_cart),
                            child: Text(
                              'Buy ${service.food.name ?? 'Food'} (${service.food.price ?? 0} coins)',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Your Tasks',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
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
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Task completed! +1 coin'),
                                  ),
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

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label),
                  Text('$value', style: Theme.of(context).textTheme.titleLarge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
