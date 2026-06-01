import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/features/auth/informed_consent/presentation/widget/informed_constend_widget.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/provider/all_provider.dart';

import 'package:provider/provider.dart';

class InformetConsentScreen extends StatefulWidget {
  const InformetConsentScreen({super.key});

  @override
  State<InformetConsentScreen> createState() => _InformetConsentScreenState();
}

class _InformetConsentScreenState extends State<InformetConsentScreen> {
  bool isChecked = false;

  void toogleAgreeparticepate() {
    setState(() {
      isChecked = !isChecked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            InformedConstendWidget(
              onTapContinue: () {
                NavigationService.navigateTo(Routes.surveyScreen);
              },

              sizedBox: Consumer<AllProviders>(
                builder: (context, provider, child) {
                  return Checkbox(
                    activeColor: AppColors.primaryColor,
                    checkColor: AppColors.cFAFAFA,
                    value: isChecked,
                    onChanged: (value) {
                      toogleAgreeparticepate();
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
    );
  }
}
