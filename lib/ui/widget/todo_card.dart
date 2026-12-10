import 'package:flutter/material.dart';
import 'package:task_pet_mka/const/colour.dart';

import '../../model/todo_list.dart';

/// Reusable card for displaying a task and its action.
class TodoCard extends StatelessWidget {
  const TodoCard({super.key, required this.todo, required this.onAction});

  final TodoList todo;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final isCompleted = todo.isCompleted ?? false;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isCompleted ? Colors.green : Colors.grey,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    todo.title ?? 'Untitled',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(todo.description ?? ''),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      TextButton(
                        onPressed: isCompleted || todo.isLoading == true
                            ? null
                            : onAction,
                        child: Text(
                          isCompleted
                              ? 'Completed'
                              : todo.actionTitle ?? 'Complete',
                        ),
                      ),
                      const SizedBox(width: 4),
                      if (todo.isLoading == true)
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colour.white,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
