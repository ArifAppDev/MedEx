import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_appbar.dart';
import 'package:med_ex/features/auth/forget_password/presentation/widget/forget_password_widget.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';


class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  TextEditingController emailConroller = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        onTap: () {
          NavigationService.goBack;
        },
        svgimg: AppIcons.arrowleft,
      ),
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              ForgetPasswordWidget(
                emailConroller: emailConroller,
                ontapSendCode: () {
                  // NavigationService.navigateTo(Routes.verifyEmailScreen);
                  if (formKey.currentState!.validate()) {
                    NavigationService.navigateTo(Routes.verifyEmailScreen);
                  } else {
                    print("Validation failed. Errors are now visible in red.");
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
