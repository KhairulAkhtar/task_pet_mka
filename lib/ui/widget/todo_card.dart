import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_pet_mka/const/colour.dart';
import 'package:task_pet_mka/helper/text_style_extension.dart';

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
      child: GestureDetector(
        onTap: isCompleted || todo.isLoading == true ? null : onAction,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16).r,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isCompleted
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: isCompleted ? Colors.green : Colors.grey,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          todo.title ?? 'Untitled',
                          style: TextStyle(
                            color: Colour.black,
                          ).titleRegularNormal(),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          todo.description ?? '',
                          style: TextStyle(
                            color: Colour.black,
                          ).titleRegularLight(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 30.h, color: Colour.mercury),
            Padding(
              padding: EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0).r,
              child: Row(
                children: [
                  Text(
                    isCompleted ? 'Completed' : todo.actionTitle ?? 'Complete',
                    style: TextStyle(
                      color: isCompleted
                          ? Colour.rainbowGrey
                          : Theme.of(context).colorScheme.primary,
                    ).titleRegularNormal(),
                  ),
                  SizedBox(width: 10.w),
                  if (todo.isLoading == true)
                    SizedBox(
                      width: 16.w,
                      height: 16.h,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Theme.of(context).colorScheme.primary,
                      ),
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
