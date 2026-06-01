import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_appbar.dart';
import 'package:med_ex/features/settings/presentation/widget/custom_app_notification_card.dart';
import 'package:med_ex/features/settings/presentation/widget/custom_email_notification_card.dart';
import 'package:med_ex/features/settings/presentation/widget/custom_reminder_timing_card.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';
import 'package:med_ex/provider/all_provider.dart';

import 'package:provider/provider.dart';

class NotificaitonScreen extends StatefulWidget {
  const NotificaitonScreen({super.key});

  @override
  State<NotificaitonScreen> createState() => _NotificaitonScreenState();
}

class _NotificaitonScreenState extends State<NotificaitonScreen> {
  bool emailNotification = true;

  void toggleEmailNotification() {
    setState(() {
      emailNotification = !emailNotification;
    });
  }

  bool _appNotification = true;
  bool get appNotification => _appNotification;

  void toggleAppNotification() {
    setState(() {
      _appNotification = !appNotification;
    });
  }

  int selectedIndexReminderTiming = -1;

  void selection(int index) {
    setState(() {
      selectedIndexReminderTiming = index;
    });
  }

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
          children: [
            UIHelper.verticalSpace(40.h),
            CustomEmailNotificationCard(
              emailnotificationSwitch: Switch(
                inactiveTrackColor: AppColors.c919EAB,
                activeTrackColor: AppColors.cFFA8A726,
                value: emailNotification,
                onChanged: (value) {
                  toggleEmailNotification();
                },
                thumbColor: const WidgetStatePropertyAll(
                  AppColors.primaryColor,
                ),
              ),
            ),

            UIHelper.customDivider(),

            CustomAppNotificationCard(
              appnotificationSwitch: Consumer<AllProviders>(
                builder: (context, provider, child) {
                  return Switch(
                    inactiveTrackColor: AppColors.c919EAB,
                    activeTrackColor: AppColors.cFFA8A726,
                    value: appNotification,
                    onChanged: (value) {
                      toggleAppNotification();
                    },
                    thumbColor: const WidgetStatePropertyAll(
                      AppColors.primaryColor,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [UIHelper.customDivider(), UIHelper.customDivider()],
              ),
            ),

            CustomReminderTimingCard(
              firstradioButton: selectedIndexReminderTiming == 0
                  ? AppIcons.circleSelect
                  : AppIcons.circle,
              secondRadioButton: selectedIndexReminderTiming == 1
                  ? AppIcons.circleSelect
                  : AppIcons.circle,
              thirdRadioButton: selectedIndexReminderTiming == 2
                  ? AppIcons.circleSelect
                  : AppIcons.circle,
              onTapFirstRadiobutton: () {
                selection(0);
              },
              onTapSecondRadiobutton: () {
                selection(1);
              },

              onTapThirdRadiobutton: () {
                selection(2);
              },
            ),
          ],
        ),
      ),
    );
  }
}
