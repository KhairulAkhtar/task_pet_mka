import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_pet_mka/helper/text_style_extension.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({
    super.key,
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
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h),
        child: Row(
          children: [
            Icon(icon, color: color),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle().labelNormal()),
                  Text('$value', style: TextStyle().valueBold()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
