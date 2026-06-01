import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/cached_network_image_widget.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomCustomerAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomCustomerAppBar({
    super.key,
    required this.imageurl,
    required this.userName,
    required this.stydyText,
    required this.onTapNotification,
  });

  final String imageurl;
  final String userName;
  final String stydyText;
  final VoidCallback onTapNotification;

  @override
  Size get preferredSize => Size.fromHeight(80.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: AppColors.cFAFAFA,
      automaticallyImplyLeading: false,
      toolbarHeight: preferredSize.height,
      titleSpacing: 0,
      title: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(1.5.sp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(160.r),
                      color: AppColors.primaryColor,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100.r),
                      child: CachedNetworkImageWidget(
                        height: 40.h,
                        width: 40.w,
                        imgUrl: imageurl,
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpace(12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                'Welcome Back,$userName!',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextFontStyle.txtfontstyle14w500c454F5B,
                              ),
                            ),
                            SizedBox(width: 4.w),
                            SvgPicture.asset(AppIcons.hi),
                          ],
                        ),
                        UIHelper.verticalSpace(4.h),
                        Text(
                          stydyText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextFontStyle.txtfontstyle12w400c919EAB,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            GestureDetector(
              onTap: onTapNotification,
              child: Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(160.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.c0x1A822D1A10percent,
                      blurRadius: 10,
                      spreadRadius: 0,
                      offset: const Offset(0, 0),
                      blurStyle: BlurStyle.outer,
                    ),
                  ],
                ),

                child: Center(child: SvgPicture.asset(AppIcons.notification)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
