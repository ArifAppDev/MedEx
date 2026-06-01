import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/common_widgets/custom_text_field.dart';
import 'package:med_ex/constants/app_validator.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomSignUpWidget extends StatelessWidget {
  const CustomSignUpWidget({
    super.key,
    required this.fullnameController,
    required this.emailConroller,
    required this.passwordController,
    required this.confirmPassController,
    required this.chooseProgramWidget,
    required this.checkbox,
    required this.onTapTerms,
    required this.onTapPrivacyPolicy,
    required this.onTapCreateAccount,
  });
  final TextEditingController fullnameController;
  final TextEditingController emailConroller;
  final TextEditingController passwordController;
  final TextEditingController confirmPassController;
  final Widget chooseProgramWidget;
  final Widget checkbox;
  final VoidCallback onTapTerms;
  final VoidCallback onTapPrivacyPolicy;
  final VoidCallback onTapCreateAccount;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIHelper.verticalSpace(70.h),
        Center(
          child: Text(
            textAlign: TextAlign.center,
            'Create an account',
            style: TextFontStyle.txtfontstyle18w700c3D3B51,
          ),
        ),
        UIHelper.verticalSpace(4.h),

        Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),

            child: Text(
              textAlign: TextAlign.center,
              'Fill your information below or register with your social account.',
              style: TextFontStyle.txtfontstyle14w400c919EAB,
            ),
          ),
        ),

        UIHelper.verticalspace24,
        Text('Full Name', style: TextFontStyle.txtfontstyle16w500c3D3B51),
        UIHelper.verticalspace12,
        CustomTextField(
          controller: fullnameController,
          hintText: 'Enter your full name',
          fillColor: AppColors.cFAFAFA,
          borderColor: AppColors.cDFE3E8,
          prefixIcon: AppIcons.person,
          borderRadius: 8.r,
          inputAction: TextInputAction.next,
          validator: AppValidator.validateFullName,
        ),
        UIHelper.verticalSpace(16.h),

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
          hintText: 'Enter password',
          fillColor: AppColors.cFAFAFA,
          borderColor: AppColors.cDFE3E8,
          prefixIcon: AppIcons.lock,
          borderRadius: 8.r,
          isPassword: true,
          inputAction: TextInputAction.next,
          validator: AppValidator.validatePassword,
        ),

        UIHelper.verticalspace16,

        Text(
          'Confirm Password',
          style: TextFontStyle.txtfontstyle16w500c3D3B51,
        ),
        UIHelper.verticalspace12,
        CustomTextField(
          controller: confirmPassController,
          hintText: 'Enter confirm password',
          fillColor: AppColors.cFAFAFA,
          borderColor: AppColors.cDFE3E8,
          prefixIcon: AppIcons.lock,
          borderRadius: 8.r,
          isPassword: true,
          inputAction: TextInputAction.done,
          validator: (value) => AppValidator.validateConfirmPassword(
            value,
            passwordController.text,
          ),
        ),

        UIHelper.verticalspace16,
        Text(
          'Residency Program',
          style: TextFontStyle.txtfontstyle16w500c3D3B51,
        ),

        UIHelper.verticalspace12,

        chooseProgramWidget,

        UIHelper.verticalspace12,
        Wrap(
          children: [
            checkbox,
            UIHelper.horizontalSpace(2.w),
            Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: Text(
                'I agree with',
                style: TextFontStyle.txtfontstyle14w400c212B36,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: GestureDetector(
                onTap: onTapTerms,
                child: Text(
                  ' Terms',
                  style: TextFontStyle.txtfontstyle14w400primaryColor,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: Text(
                ' & ',
                style: TextFontStyle.txtfontstyle14w400c212B36,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: GestureDetector(
                onTap: onTapPrivacyPolicy,
                child: Text(
                  'Privacy Policy',
                  style: TextFontStyle.txtfontstyle14w400primaryColor,
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 48.h, bottom: 32.h),
              child: CustomButtonprimary(
                title: 'Create Account',
                onTap: onTapCreateAccount,
                buttonColor: AppColors.primaryColor,
                textColor: AppColors.cF9FAFB,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
