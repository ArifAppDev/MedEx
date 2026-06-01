import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomOverviewText extends StatelessWidget {
  const CustomOverviewText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          UIHelper.verticalspace24,
          Text(
            'Overview',
            style: TextFontStyle.txtfontstyle18w700c454F5Brobotomono,
          ),
          UIHelper.verticalspace12,
        ],
      ),
    );
  }
}
