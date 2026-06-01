import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class CustomSeeAllButton extends StatelessWidget {
  final String title;
  final void Function()? onTap;
  const CustomSeeAllButton({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: const Color(0xFF222237) /* Primary-color */,
            fontSize: 20.sp,
            fontFamily: 'Public Sans',
            fontWeight: FontWeight.w700,
            height: 1.10.h,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              Text(
                'See all',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: const Color(0xFF8A8A8F),
                  fontSize: 12.sp,
                  fontFamily: 'Public Sans',
                  fontWeight: FontWeight.w500,
                  height: 1.08.h,
                ),
              ),
              UIHelper.horizontalSpace(6.w),
              SvgPicture.asset(AppIcons.basepathIcon),
            ],
          ),
        ),
      ],
    );
  }
}
