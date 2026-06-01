import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/common_widgets/custom_button.dart';
import 'package:med_ex/common_widgets/custom_text_field_matched_border.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomChangedPasswordWidget extends StatelessWidget {
  const CustomChangedPasswordWidget({
    super.key,
    required this.currentPasswordController,
    required this.newPasswordController,
    required this.confirmPasswordController,
    required this.onTapCancle,
    required this.onTapUpdatePassword,
  });

  final TextEditingController currentPasswordController;
  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;
  final VoidCallback onTapCancle;
  final VoidCallback onTapUpdatePassword;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Current Password',
          style: TextFontStyle.txtfontstyle16w500c3D3B51,
        ),

        UIHelper.verticalspace12,
        CustomTextFieldMatchBorder(
          controller: currentPasswordController,
          hintText: '***********',
          fillColor: AppColors.cFFFFFF,
          borderColor: AppColors.cFFFFFF,
          isPassword: true,
          borderRadius: 10.r,

          inputAction: TextInputAction.next,
        ),

        UIHelper.verticalspace16,

        Text('New Password', style: TextFontStyle.txtfontstyle16w500c3D3B51),

        UIHelper.verticalspace12,
        CustomTextFieldMatchBorder(
          controller: newPasswordController,
          hintText: '***********',
          fillColor: AppColors.cFFFFFF,
          borderColor: AppColors.cFFFFFF,
          borderRadius: 10.r,
          isPassword: true,
          inputAction: TextInputAction.next,
        ),
        UIHelper.verticalspace16,
        Text(
          'Confirm Password',
          style: TextFontStyle.txtfontstyle16w500c3D3B51,
        ),

        UIHelper.verticalspace12,
        CustomTextFieldMatchBorder(
          controller: confirmPasswordController,
          hintText: '***********',
          fillColor: AppColors.cFFFFFF,
          borderColor: AppColors.cFFFFFF,
          borderRadius: 10.r,
          isPassword: true,
          inputAction: TextInputAction.done,
        ),

        UIHelper.verticalSpace(40.h),

        Row(
          children: [
            Expanded(
              child: CustomButton(
                onTap: onTapCancle,
                title: 'Cancel',
                bgColor: AppColors.cF4F6F8,
                borderColor: AppColors.cF4F6F8,
                borderRadius: 10.r,
                textColor: AppColors.c919EAB,
              ),
            ),
            UIHelper.horizontalspace16,
            Expanded(
              child: CustomButton(
                onTap: onTapUpdatePassword,

                bgColor: AppColors.primaryColor,
                borderColor: AppColors.primaryColor,
                borderRadius: 10.r,
                textColor: AppColors.cF9FAFB,
                title: 'Update Password',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
