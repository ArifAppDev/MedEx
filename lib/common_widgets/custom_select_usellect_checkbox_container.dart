import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/constants/text_font_style.dart';


class CustomSelectUnselectCheckBoxContainer extends StatelessWidget {
  const CustomSelectUnselectCheckBoxContainer({
    super.key,
    required this.onTap,
    required this.title,
    required this.selectunselectIcon,
    required this.borderColor,
    required this.containerColor,
    this.useCheckbox = false,
    this.isChecked = false,
    this.onCheckboxChanged,
  });

  final VoidCallback onTap;
  final String selectunselectIcon;
  final String title;
  final Color borderColor;
  final Color containerColor;

  final bool useCheckbox;
  final bool isChecked;
  final ValueChanged<bool?>? onCheckboxChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (useCheckbox) {
          if (onCheckboxChanged != null) {
            onCheckboxChanged!(!isChecked);
          }
        } else {
          onTap();
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: borderColor, width: 1.w),
        ),
        child: Row(
          children: [
            useCheckbox
                ? SizedBox(
                    height: 20.h,
                    width: 20.w,
                    child: Checkbox(
                      activeColor: AppColors.primaryColor,
                      checkColor: AppColors.cFFFFFF,
                      value: isChecked,
                      onChanged: onCheckboxChanged,
                      visualDensity: const VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  )
                : SvgPicture.asset(
                    selectunselectIcon,
                    height: 20.h,
                    width: 20.w,
                  ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextFontStyle.txtfontstyle14w400c3D3B51,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
