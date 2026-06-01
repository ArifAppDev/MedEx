import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_image.dart';
import 'package:med_ex/common_widgets/custom_button.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/features/onboarding/presentation/widget/custom_onboarding_text_widget.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.onboardingbg),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Image.asset(AppImages.onboarding, fit: BoxFit.cover),

                    CustomOnboardingTextWidget(),
                    UIHelper.verticalSpace(40.h),
                    CustomButtonprimary(
                      title: 'Create Account',
                      onTap: () {
                        NavigationService.navigateTo(Routes.signupScreen);
                      },
                      buttonColor: AppColors.primaryColor,
                      textColor: AppColors.cF9FAFB,
                    ),
                    UIHelper.verticalspace16,
                    CustomButton(
                      onTap: () {
                        NavigationService.navigateTo(Routes.loginScreen);
                      },
                      title: 'Login',
                      bgColor: AppColors.cF4F6F8,
                      textColor: AppColors.primaryColor,
                      borderColor: AppColors.primaryColor,
                      borderRadius: 8.r,
                    ),
                  ],
                ),

                UIHelper.verticalspace32,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
