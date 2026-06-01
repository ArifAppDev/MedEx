import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_choose_program_caontainer.dart';
import 'package:med_ex/common_widgets/custom_text_field_matched_border.dart';
import 'package:med_ex/constants/app_list.dart';
import 'package:med_ex/features/auth/sign_up/presentation/widget/custom_sign_up_widget.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController fullnameController = TextEditingController();
  TextEditingController emailConroller = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController searchprogramcontroller = TextEditingController();

  final formkey = GlobalKey<FormState>();

  String? chooseProgram;

  bool isChecked = false;

  void toogleCheckBoxIAgree() {
    setState(() {
      isChecked = !isChecked;
    });
  }

  @override
  Widget build(BuildContext context) {
    final programs = AppList().programList;

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formkey,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                CustomSignUpWidget(
                  fullnameController: fullnameController,
                  emailConroller: emailConroller,
                  passwordController: passwordController,
                  confirmPassController: confirmPasswordController,

                  onTapCreateAccount: () {
                    if (formkey.currentState!.validate()) {
                      // if (!isChecked) {
                      //   return;
                      // }
                      NavigationService.navigateTo(
                        Routes.informedConsentScreen,
                      );
                    } else {
                      print(
                        "Validation failed. Errors are now visible in red.",
                      );
                    }
                  },
                  onTapPrivacyPolicy: () {},
                  onTapTerms: () {},
                  chooseProgramWidget: CustomChooseProgramContainer(
                    title: chooseProgram ?? 'Choose your program',
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) {
                          return Dialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: AppColors.cFAFAFA,
                              ),
                              height: 420.h,
                              padding: EdgeInsets.all(20.sp),
                              child: Column(
                                children: [
                                  CustomTextFieldMatchBorder(
                                    controller: searchprogramcontroller,
                                    hintText:
                                        'Search ACGME Urology programs...',
                                    fillColor: AppColors.cFFFFFF,
                                    borderColor: AppColors.cFFFFFF,
                                    prefixIcon: AppIcons.search,
                                    borderRadius: 8.r,
                                  ),
                                  UIHelper.verticalspace16,
                                  Expanded(
                                    child: ListView.builder(
                                      itemCount: programs.length,
                                      itemBuilder: (context, index) {
                                        final program = programs[index];

                                        return ListTile(
                                          title: Text(
                                            program,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          onTap: () {
                                            setState(() {
                                              chooseProgram = program;
                                            });
                                            NavigationService.goBack;
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                  checkbox: Checkbox(
                    activeColor: AppColors.primaryColor,
                    checkColor: AppColors.cFAFAFA,
                    value: isChecked,
                    onChanged: (_) {
                      toogleCheckBoxIAgree();
                    },
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
                UIHelper.verticalspace24,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
