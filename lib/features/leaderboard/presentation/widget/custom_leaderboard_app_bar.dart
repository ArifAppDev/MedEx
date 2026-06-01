// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomLeadearBoardAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String? title;

  const CustomLeadearBoardAppBar({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      automaticallyImplyLeading: false,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Leaderboard',
            style: TextFontStyle.txtfontstyle16w500c454F5BrobotoMono,
          ),
          UIHelper.verticalSpace(4.h),
          Text(
            'See how you rank against other residents',
            style: TextFontStyle.txtfontstyle14w400c637381atkinsonHyperlegible,
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
