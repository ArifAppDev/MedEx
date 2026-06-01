import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class QuestCompleteScreen extends StatefulWidget {
  final List<Map<String, dynamic>> questions; // <--- add this
  final List<int> selectedIndexes;
  final List<List<bool>> multiSelected;
  final int totalScore;

  const QuestCompleteScreen({
    super.key,
    required this.questions,
    required this.selectedIndexes,
    required this.multiSelected,
    required this.totalScore,
  });

  // Factory method to handle arguments from Navigator
  factory QuestCompleteScreen.fromArgs(Map<String, dynamic>? args) {
    return QuestCompleteScreen(
      questions: List<Map<String, dynamic>>.from(args?['questions'] ?? []),
      selectedIndexes: List<int>.from(args?['selectedIndexes'] ?? []),
      multiSelected: List<List<bool>>.from(args?['multiSelected'] ?? []),
      totalScore: args?['totalScore'] ?? 0,
    );
  }

  @override
  State<QuestCompleteScreen> createState() => _QuestCompleteScreenState();
}

class _QuestCompleteScreenState extends State<QuestCompleteScreen> {
  int correctCount = 0;
  double accuracy = 0;

  @override
  void initState() {
    super.initState();
    calculateStats();
  }

  void calculateStats() {
    int correct = 0;
    final questions = widget.questions;
    final selectedIndexes = widget.selectedIndexes;
    final multiSelected = widget.multiSelected;

    for (int i = 0; i < questions.length; i++) {
      final question = questions[i];
      final correctAnsIndex = question['correctedAns'];
      int selectedIndex = (i == 2)
          ? (multiSelected.length > i
                ? multiSelected[i].indexWhere((e) => e)
                : -1)
          : (selectedIndexes.length > i ? selectedIndexes[i] : -1);

      if ((selectedIndex + 1) == correctAnsIndex) {
        correct++;
      }
    }

    setState(() {
      correctCount = correct;
      accuracy = questions.isNotEmpty ? (correct / questions.length) * 100 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final questionsLength = widget.questions.length;
    final totalScore = widget.totalScore;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.cFFFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0x26A8A726),
                        blurRadius: 20,
                        spreadRadius: -1,
                        offset: Offset(0, 0),
                        blurStyle: BlurStyle.outer,
                      ),
                    ],
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    children: [
                      SvgPicture.asset(AppIcons.questcomplete),
                      UIHelper.verticalspace16,
                      Text(
                        'Quest Complete!',
                        style: TextFontStyle.txtfontstyle18w700c3D3B51,
                      ),
                      UIHelper.verticalSpace(8.h),
                      Text(
                        "Great job finishing today's quest",
                        style: TextFontStyle.txtfontstyle14w700c637381,
                      ),
                      UIHelper.verticalspace24,
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: AppColors.cFFF7F7,
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 14.h,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Correct',
                                    style:
                                        TextFontStyle.txtfontstyle14w400c4A5565,
                                  ),
                                  UIHelper.verticalSpace(4.h),
                                  Text(
                                    '$correctCount/$questionsLength',
                                    style: TextFontStyle
                                        .txtfontstyle18w700primaryColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 16.w), // spacing
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: AppColors.cFFF7F7,
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 14.h,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    textAlign: TextAlign.center,
                                    'Accuracy',
                                    style:
                                        TextFontStyle.txtfontstyle14w400c4A5565,
                                  ),
                                  UIHelper.verticalSpace(4.h),
                                  Text(
                                    '${accuracy.toStringAsFixed(1)}%',
                                    style: TextFontStyle
                                        .txtfontstyle18w700primaryColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: AppColors.cFFF7F7,
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 14.h,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Points',
                                    style:
                                        TextFontStyle.txtfontstyle14w400c4A5565,
                                  ),
                                  UIHelper.verticalSpace(4.h),
                                  Text(
                                    '$totalScore',
                                    style: TextFontStyle
                                        .txtfontstyle18w700primaryColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      UIHelper.verticalspace32,
                      CustomButtonprimary(
                        prefixsvgicon: AppIcons.arrowleftround,
                        title: 'Back to Home',
                        onTap: () {
                          NavigationService.navigateTo(Routes.navigationScreen);
                        },
                        buttonColor: AppColors.primaryColor,
                        textColor: AppColors.cF9FAFB,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
