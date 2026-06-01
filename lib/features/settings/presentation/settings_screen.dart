import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/assets_helper/app_image.dart';
import 'package:med_ex/common_widgets/cached_network_image_widget.dart';
import 'package:med_ex/common_widgets/custom_button.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/features/settings/presentation/widget/custom_logout_card.dart';
import 'package:med_ex/features/settings/presentation/widget/custom_profile_bottom_card_widget.dart';
import 'package:med_ex/features/settings/presentation/widget/custom_profile_top_card_widget.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImages.settingsbg,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: SizedBox(
              height: screenHeight,
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: screenHeight * 0.12),
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100.r),
                        child: CachedNetworkImageWidget(
                          imgUrl:
                              "https://images.unsplash.com/photo-1474575695008-52c137c36eef",
                          height: 100.h,
                          width: 100.w,
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(8.h),
                    Text(
                      'Eddie Lake',
                      style: TextFontStyle.txtfontstyle16w500c454F5BrobotoMono,
                    ),
                    UIHelper.verticalSpace(6.h),
                    Text(
                      's.t.sharkey@outlook.com',
                      style: TextFontStyle
                          .txtfontstyle16w400c919EABatkinsonHyperlegible,
                    ),
                    UIHelper.verticalSpace(50.h),
                    CustomProfileTopCardWidget(
                      topicon: AppIcons.profiledit,
                      toptitle: 'Personal Information',
                      onTap: () {
                        NavigationService.navigateTo(
                          Routes.personalInformationScreen,
                        );
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: UIHelper.customDivider(),
                    ),
                    CustomProfileBottomCardWidget(
                      bottomicon: AppIcons.questpreferance,
                      bottomtitle: 'Quest Preferance',
                      onTap: () {
                        NavigationService.navigateTo(
                          Routes.questPrefenceScreen,
                        );
                      },
                    ),

                    UIHelper.verticalspace16,
                    CustomProfileTopCardWidget(
                      topicon: AppIcons.notificationprofile,
                      toptitle: 'Notifications',
                      onTap: () {
                        NavigationService.navigateTo(Routes.notificationScreen);
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: UIHelper.customDivider(),
                    ),
                    CustomProfileBottomCardWidget(
                      bottomicon: AppIcons.security,
                      bottomtitle: 'Security',
                      onTap: () {
                        NavigationService.navigateTo(Routes.securityScreen);
                      },
                    ),

                    UIHelper.verticalspace16,
                    CustomProfileTopCardWidget(
                      topicon: AppIcons.help,
                      toptitle: 'Help & Support',
                      onTap: () {
                        NavigationService.navigateTo(Routes.helpsuppotScreen);
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: UIHelper.customDivider(),
                    ),
                    CustomProfileBottomCardWidget(
                      bottomicon: AppIcons.privacy,
                      bottomtitle: 'Privacy Policy',
                      onTap: () {
                        NavigationService.navigateTo(
                          Routes.privacyPoliceyScreen,
                        );
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: UIHelper.customDivider(),
                    ),

                    CustomLogoutCard(
                      icon: AppIcons.logout,
                      onTapLogout: () {
                        _showLogoutDialog();
                      },
                      title: 'Logout',
                    ),

                    UIHelper.verticalspace32,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Container(
          padding: EdgeInsets.all(24.sp),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(AppIcons.logoutbig),
              UIHelper.verticalspace24,
              Text(
                'Logout!',
                style: TextFontStyle.txtfontstyle16w700c454F5BrobotoMono,
              ),
              UIHelper.verticalSpace(8.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                child: Text(
                  textAlign: TextAlign.center,
                  'Are you sure you want to log out? Your data is safe',
                  style: TextFontStyle
                      .txtfontstyle14w400c919EABatkinsonHyperlegible,
                ),
              ),
              UIHelper.verticalspace24,
              Row(
                children: [
                  Expanded(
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
                      title: 'Logout',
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
      ),
    );
  }
}
