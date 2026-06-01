import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_appbar.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        onTap: () {
          NavigationService.goBack;
        },
        svgimg: AppIcons.arrowleft,
        title: 'Privacy Policy',
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(25.h),
            Text(
              'Privacy Policy',
              style: TextFontStyle.txtfontstyle18w500c212B36,
            ),
            UIHelper.verticalSpace(8.h),
            Text(
              'Last updated : May 24, 2025',
              style: TextFontStyle.txtfontstyle18w500c4A5565,
            ),
            UIHelper.verticalSpace(24.h),
            Text(
              'Introduction',
              style: TextFontStyle.txtfontstyle18w500c212B36,
            ),
            UIHelper.verticalSpace(8.h),
            UIHelper.verticalspace16,
            Text(
              'Welcome to our Privacy Policy. Your privacy is critically important to us. This policy describes how we collect, use, protect, and share your personal information when you use our email management application.',
              style: TextFontStyle.txtfontstyle18w500c4A5565,
            ),
            UIHelper.verticalspace16,
          ],
        ),
      ),
    );
  }
}
