import 'package:flutter/material.dart';
import 'package:task_pet_mka/ui/widget/result_bottom_sheet.dart';

extension ResultBottomSheetContext on BuildContext {
  /// Opens a reusable result bottom sheet.
  Future<void> showResultBottomSheet({
    required bool isSuccess,
    required String message,
  }) {
    return showModalBottomSheet<void>(
      context: this,
      builder: (_) => ResultBottomSheet(isSuccess: isSuccess, message: message),
    );
  }
}
