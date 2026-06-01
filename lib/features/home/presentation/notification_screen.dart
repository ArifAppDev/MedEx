import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_appbar.dart';
import 'package:med_ex/constants/app_list.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/features/home/presentation/widget/custom_notification_widget.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        onTap: () {
          NavigationService.goBack;
        },
        svgimg: AppIcons.arrowleft,
        title: 'Notifications',
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalspace24,
            Padding(
              padding: EdgeInsets.only(left: 16.w),
              child: Text(
                'Today',
                style: TextFontStyle.txtfontstyle14w500c919EABrobotoMono,
              ),
            ),
            UIHelper.verticalspace16,
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: AppList().todayNotificationList.length,
              itemBuilder: (context, index) {
                return CustomNotificationWidget(
                  icon: AppList().todayNotificationList[index]['icon'],
                  title: AppList().todayNotificationList[index]['title'],
                  subtitle: AppList().todayNotificationList[index]['subtitle'],
                  notificaitonTime:
                      AppList().todayNotificationList[index]['time'],
                );
              },
            ),

            Padding(
              padding: EdgeInsets.only(left: 16.w, top: 32.h, bottom: 12.h),
              child: Text(
                'Earliar',
                style: TextFontStyle.txtfontstyle14w500c919EABrobotoMono,
              ),
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: AppList().earlierNotificationList.length,
              itemBuilder: (context, index) {
                return CustomNotificationWidget(
                  icon: AppList().todayNotificationList[index]['icon'],
                  title: AppList().todayNotificationList[index]['title'],
                  subtitle: AppList().todayNotificationList[index]['subtitle'],
                  notificaitonTime:
                      AppList().todayNotificationList[index]['time'],
                );
              },
            ),

            UIHelper.verticalspace32,
          ],
        ),
      ),
    );
  }
}
