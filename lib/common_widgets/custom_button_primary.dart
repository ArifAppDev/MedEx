import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class CustomButtonprimary extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color buttonColor;
  final Color textColor;
  final String? svgicon;
  final String? prefixsvgicon;

  const CustomButtonprimary({
    super.key,
    required this.title,
    required this.onTap,
    required this.buttonColor,
    required this.textColor,
    this.svgicon,
    this.prefixsvgicon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(8.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (prefixsvgicon != null) SvgPicture.asset(prefixsvgicon!),
            UIHelper.horizontalSpace(8.h),
            Text(
              title,
              style: TextFontStyle.txtfontstyle16w500cF9FAFB.copyWith(
                fontSize: 16.sp,
                color: textColor,
              ),
            ),
            UIHelper.horizontalSpace(8.h),

            if (svgicon != null) SvgPicture.asset(svgicon!),
          ],
        ),
      ),
    );
  }
}
