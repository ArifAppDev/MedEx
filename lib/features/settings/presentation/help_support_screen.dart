import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_appbar.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        onTap: () {
          NavigationService.goBack;
        },
        svgimg: AppIcons.arrowleft,
        title: 'Help & Support',
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(44.h),

            Text(
              'Emergency call',
              style: TextFontStyle.txtfontstyle20w500c919EABmanrope,
            ),
            UIHelper.verticalspace12,
            Text(
              '123456789',
              style: TextFontStyle.txtfontstyle20w600AppColorsmBmanrope,
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              'Support',
              style: TextFontStyle.txtfontstyle20w500c919EABmanrope,
            ),
            UIHelper.verticalspace12,
            Text(
              'www.example.com',
              style: TextFontStyle.txtfontstyle20w600AppColorsmBmanrope,
            ),
          ],
        ),
      ),
    );
  }
}
