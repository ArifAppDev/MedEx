// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/constants/text_font_style.dart';


class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final String? svgimg;
  final VoidCallback onTap;
  const CustomAppbar({super.key, this.title, this.svgimg, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      automaticallyImplyLeading: false,
      title: Stack(
        alignment: Alignment.center,
        children: [
          if (svgimg != null)
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: onTap,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 11.h,
                  ),

                  decoration: BoxDecoration(
                    color: AppColors.cF9FAFB,
                    borderRadius: BorderRadius.circular(200.r),

                    boxShadow: [
                      BoxShadow(
                        color: AppColors.cFFD1D1,
                        blurRadius: 10,
                        spreadRadius: 0,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    svgimg!,
                    height: 16.h,
                    width: 20.w,

                    colorFilter: ColorFilter.mode(
                      AppColors.c000000,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),

          if (title != null)
            Center(
              child: Text(
                title!,
                style: TextFontStyle.txtfontstyle16w700c3D3B51,
              ),
            ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
