import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_appbar.dart';
import 'package:med_ex/common_widgets/custom_button.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        onTap: () {
          NavigationService.goBack;
        },
        svgimg: AppIcons.arrowleft,
        title: 'Security',
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            UIHelper.verticalSpace(40.h),
            CustomButton(
              onTap: () {
                NavigationService.navigateTo(Routes.changePasswordScreen);
              },
              title: 'Change Password',
              bgColor: AppColors.cFFFFFF,
              borderColor: AppColors.cFFFFFF,
              borderRadius: 8.r,
              prefixsvgicon: AppIcons.changePassword,
              textColor: AppColors.c919EAB,
            ),

            UIHelper.verticalspace12,
            CustomButton(
              onTap: () {
                showDialog(
                  barrierDismissible: true,
                  context: context,
                  builder: (context) {
                    return Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.all(24.sp),

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              AppIcons.disable,
                              height: 50.h,
                              width: 50.w,
                            ),
                            UIHelper.verticalspace24,
                            Text(
                              'Disable Account !',
                              style: TextFontStyle
                                  .txtfontstyle16w700c454F5BrobotoMono,
                            ),
                            UIHelper.verticalSpace(8.h),
                            Text(
                              textAlign: TextAlign.center,
                              'Your progress, points, and activity data will no longer be accessible.',
                              style: TextFontStyle
                                  .txtfontstyle14w400c919EABatkinsonHyperlegible,
                            ),
                            UIHelper.verticalspace24,
                            Row(
                              children: [
                                SizedBox(
                                  width: 80.w,
                                  child: CustomButton(
                                    onTap: () {
                                      NavigationService.goBack;
                                    },
                                    title: 'Cancel',
                                    bgColor: AppColors.cF9FAFB,
                                    borderColor: AppColors.cF9FAFB,
                                    borderRadius: 8.r,
                                    textColor: AppColors.c919EAB,
                                  ),
                                ),
                                UIHelper.horizontalspace12,
                                Expanded(
                                  child: CustomButton(
                                    onTap: () {},
                                    title: 'Disable Account',
                                    bgColor: AppColors.primaryColor,
                                    borderColor: AppColors.primaryColor,
                                    borderRadius: 8.r,
                                    textColor: AppColors.cF9FAFB,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
              title: 'Disable Account',
              bgColor: AppColors.cFFE7D9,
              borderColor: AppColors.cFFFFFF,
              borderRadius: 8.r,
              prefixsvgicon: AppIcons.disable,
              textColor: AppColors.cB72136,
            ),
          ],
        ),
      ),
    );
  }
}
