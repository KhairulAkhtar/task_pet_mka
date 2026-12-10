import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_pet_mka/const/colour.dart';

class BaseButton extends StatelessWidget {
  const BaseButton({
    super.key,
    required this.onPressed,
    this.backgroundColor = Colour.white,
    this.child,
    this.icon,
    this.width,
    this.height,
    this.isLoading = false,
    this.isDisabled = false,
  });

  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Widget? child;
  final Widget? icon;
  final double? width;
  final double? height;
  final bool isLoading;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 36.h,
      child: ElevatedButton.icon(
        onPressed: isLoading || isDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          shape: const StadiumBorder(),
          backgroundColor: isDisabled
              ? Colour.rainbowGrey
              : backgroundColor ?? Colour.white,
        ),
        icon: isLoading
            ? SizedBox(
                height: 24.h,
                width: 24.w,
                child: CircularProgressIndicator(
                  strokeWidth: 3.w,
                  valueColor: AlwaysStoppedAnimation<Color>(Colour.white),
                ),
              )
            : icon,
        label: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
