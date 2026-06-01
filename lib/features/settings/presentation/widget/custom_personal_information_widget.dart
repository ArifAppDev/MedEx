import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button.dart';
import 'package:med_ex/common_widgets/custom_text_field.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomPersonalInformationWidget extends StatelessWidget {
  const CustomPersonalInformationWidget({
    super.key,
    required this.fullnameController,
    required this.emailConroller,
    required this.dropdown,
    required this.onTapCancel,
    required this.onTapsaveChanges,
  });

  final TextEditingController fullnameController;
  final TextEditingController emailConroller;
  final Widget dropdown;
  final VoidCallback onTapCancel;
  final VoidCallback onTapsaveChanges;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Full Name', style: TextFontStyle.txtfontstyle16w500c3D3B51),
        UIHelper.verticalSpace(8.h),

        CustomTextField(
          controller: fullnameController,
          hintText: 'Eddie Lake',
          fillColor: AppColors.cFAFAFA,
          borderColor: AppColors.cDFE3E8,
          prefixIcon: AppIcons.person,
          borderRadius: 8.r,
          inputAction: TextInputAction.next,
        ),
        UIHelper.verticalspace16,
        Text('Email', style: TextFontStyle.txtfontstyle16w500c3D3B51),
        UIHelper.verticalSpace(8.h),

        CustomTextField(
          controller: emailConroller,
          hintText: 's.t.sharkey@outlook.com',
          fillColor: AppColors.cFAFAFA,
          borderColor: AppColors.cDFE3E8,
          prefixIcon: AppIcons.mail,
          borderRadius: 8.r,
          inputAction: TextInputAction.done,
        ),

        UIHelper.verticalspace16,
        Text(
          'Residency Program',
          style: TextFontStyle.txtfontstyle16w500c3D3B51,
        ),
        UIHelper.verticalspace12,
        dropdown,

        UIHelper.verticalSpace(40.h),
        Row(
          children: [
            Expanded(
              child: CustomButton(
                onTap: onTapCancel,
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
                onTap: onTapsaveChanges,

                bgColor: AppColors.primaryColor,
                borderColor: AppColors.primaryColor,
                borderRadius: 10.r,
                textColor: AppColors.cF9FAFB,
                title: 'Save Changes',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
