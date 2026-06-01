// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_storage/get_storage.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/constants/app_constants.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/navigation_service.dart';


class MyProfileAppbar extends StatelessWidget implements PreferredSizeWidget {
  String text;
  void Function()? onTap;
  MyProfileAppbar({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              NavigationService.goBack;
            },
            child: Icon(
              GetStorage().read(kKeyLanguage) == 'ar'
                  ? Icons.keyboard_arrow_right
                  : Icons.keyboard_arrow_left,
              color: AppColors.c000000,
            ),
          ),
          Text(text, style: TextFontStyle.txtfontstyle26w600cFFFFF),
          GestureDetector(
            onTap: onTap,
            child: SvgPicture.asset(AppIcons.basepathIcon),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
