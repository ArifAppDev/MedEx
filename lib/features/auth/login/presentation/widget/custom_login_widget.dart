import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/common_widgets/custom_text_field.dart';
import 'package:med_ex/constants/app_validator.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomLoginWidget extends StatelessWidget {
  const CustomLoginWidget({
    super.key,
    required this.emailConroller,
    required this.passwordController,
    required this.sizedBox,
    required this.onTapLogin,
    required this.forgetpassWord,
    required this.onTapCreateAccount,
  });

  final TextEditingController emailConroller;
  final TextEditingController passwordController;
  final Widget sizedBox;
  final VoidCallback onTapLogin;
  final VoidCallback forgetpassWord;
  final VoidCallback onTapCreateAccount;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIHelper.verticalSpace(100.h),
        Center(
          child: Text(
            textAlign: TextAlign.center,
            'Welcome Back!',
            style: TextFontStyle.txtfontstyle16w700c3D3B51,
          ),
        ),
        UIHelper.verticalSpace(4.h),
        Center(
          child: Text(
            textAlign: TextAlign.center,
            'Login to keep track of your Progress',
            style: TextFontStyle.txtfontstyle14w400c919EAB,
          ),
        ),

        UIHelper.verticalspace24,
        Text('Email', style: TextFontStyle.txtfontstyle16w500c3D3B51),
        UIHelper.verticalspace12,

        CustomTextField(
          controller: emailConroller,
          hintText: 'Enter your email',
          fillColor: AppColors.cFAFAFA,
          borderColor: AppColors.cDFE3E8,
          prefixIcon: AppIcons.mail,
          borderRadius: 8.r,
          inputAction: TextInputAction.next,
          validator: AppValidator.validateEmail,
        ),
        UIHelper.verticalspace16,

        Text('Password', style: TextFontStyle.txtfontstyle16w500c3D3B51),
        UIHelper.verticalspace12,

        CustomTextField(
          controller: passwordController,
          hintText: 'Enter your email',
          fillColor: AppColors.cFAFAFA,
          borderColor: AppColors.cDFE3E8,
          prefixIcon: AppIcons.lock,
          borderRadius: 8.r,
          isPassword: true,
          inputAction: TextInputAction.done,
          validator: AppValidator.validatePassword,
        ),
        UIHelper.verticalspace12,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                sizedBox,
                Text(
                  'Remember Password',
                  style: TextFontStyle.txtfontstyle12w400c454F5B,
                ),
              ],
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: forgetpassWord,
                  child: Text(
                    'Forget Password?',
                    style: TextFontStyle.txtfontstyle12w400primaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),

        UIHelper.verticalSpace(48.h),
        CustomButtonprimary(
          title: 'Login',
          onTap: onTapLogin,
          buttonColor: AppColors.primaryColor,
          textColor: AppColors.cF4F6F8,
        ),
        UIHelper.verticalspace12,

        Wrap(
          children: [
            Text(
              'Doesn’t have an account? ',
              style: TextFontStyle.txtfontstyle14w400cc919EAB,
            ),
            GestureDetector(
              onTap: onTapCreateAccount,
              child: Text(
                'Create Account',
                style: TextFontStyle.txtfontstyle14w400primaryColorrobotomono,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
