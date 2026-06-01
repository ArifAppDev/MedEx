import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/common_widgets/custom_text_field.dart';
import 'package:med_ex/constants/app_validator.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class CreateNewPasswordWidget extends StatelessWidget {
  const CreateNewPasswordWidget({
    super.key,
    required this.newPasswordController,
    required this.confirmPasswordController,
    required this.onTapResetPassword,
  });

  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;
  final VoidCallback onTapResetPassword;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIHelper.verticalspace24,
        Text(
          'Enter your new password',
          style: TextFontStyle.txtfontstyle16w700c3D3B51,
        ),
        UIHelper.verticalSpace(8.h),
        Text(
          'Secure your account with a new password',
          style: TextFontStyle.txtfontstyle14w400c919EAB,
        ),
        UIHelper.verticalspace24,
        Text('New password', style: TextFontStyle.txtfontstyle16w500c3D3B51),
        UIHelper.verticalspace12,

        CustomTextField(
          controller: newPasswordController,
          hintText: '123456879',
          fillColor: AppColors.cFAFAFA,
          borderColor: AppColors.cDFE3E8,
          prefixIcon: AppIcons.lock,
          borderRadius: 8.r,
          isPassword: true,
          inputAction: TextInputAction.next,
          validator: AppValidator.validatePassword,
        ),

        UIHelper.verticalspace24,
        Text(
          'Confirm password',
          style: TextFontStyle.txtfontstyle16w500c3D3B51,
        ),
        UIHelper.verticalspace12,
        CustomTextField(
          controller: confirmPasswordController,
          hintText: 'Enter confirm password',
          fillColor: AppColors.cFAFAFA,
          borderColor: AppColors.cDFE3E8,
          prefixIcon: AppIcons.lock,
          borderRadius: 8.r,
          isPassword: true,
          inputAction: TextInputAction.next,
          validator: (value) => AppValidator.validateConfirmPassword(
            value,
            newPasswordController.text,
          ),
        ),
        UIHelper.verticalspace24,
        CustomButtonprimary(
          title: 'Reset Password',
          onTap: onTapResetPassword,
          buttonColor: AppColors.primaryColor,
          textColor: AppColors.cF9FAFB,
        ),
      ],
    );
  }
}
