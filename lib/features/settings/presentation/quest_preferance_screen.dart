import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_appbar.dart';
import 'package:med_ex/features/settings/presentation/widget/custom_quest_preference_card.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class QuestPreferanceScreen extends StatefulWidget {
  const QuestPreferanceScreen({super.key});

  @override
  State<QuestPreferanceScreen> createState() => _QuestPreferanceScreenState();
}

class _QuestPreferanceScreenState extends State<QuestPreferanceScreen> {
  int selectedIndexquest = -1;

  void selection(int index) {
    setState(() {
      selectedIndexquest = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        onTap: () {
          NavigationService.goBack;
        },
        title: 'Quest Preferance',
        svgimg: AppIcons.arrowleft,
      ),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            UIHelper.verticalSpace(40.h),
            CustomQuestPreferenceCard(
              onTap: () {
                selection(0);
              },
              title: 'Daily Quests',
              subtitle: 'Complete questions per day',
              questNumber: '5',
              borderColor: selectedIndexquest == 0
                  ? AppColors.primaryColor
                  : AppColors.cFFFFFF,
              cardColor: selectedIndexquest == 0
                  ? AppColors.cFFEAE
                  : AppColors.cFFFFFF,
              questContainerColor: selectedIndexquest == 0
                  ? AppColors.cFFFFFF
                  : AppColors.cDFE3E8,
              selectUnselectIcon: selectedIndexquest == 0
                  ? AppIcons.circleSelect
                  : AppIcons.circle,
            ),
            UIHelper.verticalspace16,

            CustomQuestPreferenceCard(
              onTap: () {
                selection(1);
              },
              title: 'Weekly Quests',
              subtitle: 'Complete questions per week',
              questNumber: '45',
              borderColor: selectedIndexquest == 1
                  ? AppColors.primaryColor
                  : AppColors.cFFFFFF,
              cardColor: selectedIndexquest == 1
                  ? AppColors.cFFEAE
                  : AppColors.cFFFFFF,
              questContainerColor: selectedIndexquest == 1
                  ? AppColors.cFFFFFF
                  : AppColors.cDFE3E8,
              selectUnselectIcon: selectedIndexquest == 1
                  ? AppIcons.circleSelect
                  : AppIcons.circle,
            ),
          ],
        ),
      ),
    );
  }
}
