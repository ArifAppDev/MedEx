import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class SucessfullScreen extends StatefulWidget {
  const SucessfullScreen({super.key});

  @override
  State<SucessfullScreen> createState() => _SucessfullScreenState();
}

class _SucessfullScreenState extends State<SucessfullScreen> {
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formkey,
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                SvgPicture.asset(AppIcons.done),
                UIHelper.verticalspace24,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 60.w),

                  child: Text(
                    textAlign: TextAlign.center,
                    'Your new password ready to use!',
                    style: TextFontStyle.txtfontstyle16w700c3D3B51,
                  ),
                ),

                UIHelper.verticalSpace(35.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 60.w),
                  child: CustomButtonprimary(
                    title: 'Go to Home',
                    onTap: () {
                      NavigationService.navigateTo(Routes.navigationScreen);
                    },
                    buttonColor: AppColors.primaryColor,
                    textColor: AppColors.cF9FAFB,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
