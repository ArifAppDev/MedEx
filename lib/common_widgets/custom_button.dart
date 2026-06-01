import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

import '../constants/text_font_style.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final Color? borderColor;
  final Color? bgColor;
  final Color? textColor;
  final double? borderRadius;
  final String? svgicon;
  final String? prefixsvgicon;

  const CustomButton({
    super.key,
    required this.onTap,
    required this.title,
    this.borderColor = AppColors.cFFFFFF,
    this.bgColor = AppColors.cFFFFFF,
    this.textColor = AppColors.cFFFFFF,
    this.borderRadius,
    this.svgicon,
    this.prefixsvgicon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(color: borderColor!, width: 1.w),
          borderRadius: BorderRadius.circular(borderRadius ?? 100.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 2.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (prefixsvgicon != null) SvgPicture.asset(prefixsvgicon!),
              UIHelper.horizontalSpace(6.h),
              Flexible(
                child: Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  title,
                  style: TextFontStyle.txtfontstyle16w400primaryColor.copyWith(
                    color: textColor,
                  ),
                ),
              ),
              UIHelper.horizontalSpace(6.h),

              if (svgicon != null) SvgPicture.asset(svgicon!),
            ],
          ),
        ),
      ),
    );
  }
}

// Container(
//         decoration: BoxDecoration(
//           color: bgColor,
//           border: Border.all(color: borderColor!, width: 1.w),
//           borderRadius: BorderRadius.circular(borderRadius ?? 100.r),
//         ),
//         child: Padding(
//           padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 14.w),
//           child: Center(
//             child: Text(
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               text.tr,
//               style: TextFontStyle.txtfontstyle16w400primaryColor.copyWith(
//                 color: textColor,
//               ),
//             ),
//           ),
//         ),
//       ),
