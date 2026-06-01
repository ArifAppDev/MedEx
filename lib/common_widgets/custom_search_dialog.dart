import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_text_field.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class CustomSearchDialog extends StatelessWidget {
  const CustomSearchDialog({
    super.key,
    required this.searchController,
    required this.listviewbuilder,
    required this.statecityName,
  });

  final TextEditingController searchController;
  final Widget listviewbuilder;
  final String statecityName;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 420.h,

        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select $statecityName',
              style: TextFontStyle.txtfontstyle26w600cFFFFF,
            ),
            UIHelper.verticalspace16,
            CustomTextField(
              prefixIcon: AppIcons.basepathIcon,
              controller: searchController,
              hintText: 'Search...',
              fillColor: AppColors.cFFFFFF,
              borderColor: AppColors.c000000,
            ),
            UIHelper.verticalspace16,
            Expanded(child: listviewbuilder),
          ],
        ),
      ),
    );
  }
}
