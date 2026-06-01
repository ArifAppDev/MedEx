// common_widget/pinput_field.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:pinput/pinput.dart';

class PinputField extends StatefulWidget {
  final TextEditingController? controller;

  const PinputField({super.key, this.controller});

  @override
  State<PinputField> createState() => _PinputFieldState();
}

class _PinputFieldState extends State<PinputField> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _pinController;
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _pinController = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _pinController.dispose();
    }
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const focusedBorderColor = AppColors.primaryColor;
    // const fillColor = AppColors.primary5percent;
    // ignore: unused_local_variable
    const borderColor = AppColors.cDFE3E8;

    final defaultPinTheme = PinTheme(
      width: 48.w,
      height: 48.h,
      textStyle: const TextStyle(fontSize: 20, color: AppColors.c000000),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.cDFE3E8),
      ),
    );
    return Form(
      key: _formKey,
      child: Column(
        // mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Pinput(
              length: 6,
              controller: _pinController,
              focusNode: _focusNode,
              defaultPinTheme: defaultPinTheme,
              separatorBuilder: (_) => const SizedBox(width: 8),
              showCursor: true,

              cursor: AnimatedBuilder(
                animation: _focusNode,
                builder: (context, child) {
                  final bool isFocused = _focusNode.hasFocus;
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 2.w,
                        height: 20.h,
                        color: isFocused
                            ? AppColors.primaryColor
                            : AppColors.cDFE3E8,
                      ),
                    ],
                  );
                },
              ),

              focusedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  borderRadius: BorderRadius.circular(8.r),
                  color: AppColors.cFFEAEA,
                  border: Border.all(color: focusedBorderColor, width: 1.w),
                ),
              ),
              submittedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  color: AppColors.cFFFFFF,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(color: focusedBorderColor, width: 1.w),
                ),
              ),
              errorPinTheme: defaultPinTheme.copyBorderWith(
                border: Border.all(color: Colors.redAccent, width: 1.w),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
