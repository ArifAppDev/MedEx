import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/features/auth/login/presentation/widget/custom_login_widget.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/provider/all_provider.dart';

import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formkey = GlobalKey<FormState>();

  bool isCheckedRemeberPass = false;

  void toogleCheckBoRememberPass() {
    setState(() {
      isCheckedRemeberPass = !isCheckedRemeberPass;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formkey,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              CustomLoginWidget(
                forgetpassWord: () {
                  NavigationService.navigateTo(Routes.forgetPasswordScreen);
                },
                onTapCreateAccount: () {
                  NavigationService.navigateTo(Routes.signupScreen);
                },
                onTapLogin: () {
                  // NavigationService.navigateTo(Routes.navigationScreen);

                  if (formkey.currentState!.validate()) {
                    NavigationService.navigateTo(Routes.navigationScreen);
                  } else {
                    print("Validation failed. Errors are now visible in red.");
                  }
                },
                emailConroller: emailController,
                passwordController: passwordController,
                sizedBox: Consumer<AllProviders>(
                  builder: (context, provider, child) {
                    return Checkbox(
                      activeColor: AppColors.primaryColor,
                      checkColor: AppColors.cFAFAFA,
                      value: isCheckedRemeberPass,
                      onChanged: (value) {
                        toogleCheckBoRememberPass();
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
