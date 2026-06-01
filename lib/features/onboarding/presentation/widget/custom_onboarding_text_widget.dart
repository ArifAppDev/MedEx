import 'package:flutter/material.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomOnboardingTextWidget extends StatelessWidget {
  const CustomOnboardingTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Welcome to GAMURS',
          textAlign: TextAlign.center,
          style: TextFontStyle.txtfontstyle20w500c454F5B,
        ),

        UIHelper.verticalspace12,

        Text(
          'Access structured urology practice questions, track your progress, and compare performance with peers.',
          textAlign: TextAlign.center,
          style: TextFontStyle.txtfontstyle14w500c919EAB,
        ),
      ],
    );
  }
}
