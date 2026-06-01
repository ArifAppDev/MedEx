import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/assets_helper/app_image.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/common_widgets/custom_select_usellect_checkbox_container.dart';
import 'package:med_ex/constants/app_list.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

import 'package:percent_indicator/percent_indicator.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  late PageController _pageController;
  int _currentPage = 0;
  double _progressPercent = 0.0;

  final List<Map<String, dynamic>> _questions = AppList().questionandlist;

  late List<int> _selectedIndexes;
  late List<bool> _multiSelected;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    _selectedIndexes = List.filled(_questions.length, -1);

    final multiSelectCount = _questions[2].keys
        .where((k) => k.startsWith('ans'))
        .length;
    _multiSelected = List.filled(multiSelectCount, false);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _updateProgress() {
    int answeredCount = 0;
    for (int i = 0; i < _questions.length; i++) {
      if (i == 2) {
        if (_multiSelected.any((element) => element)) answeredCount++;
      } else {
        if (_selectedIndexes[i] != -1) answeredCount++;
      }
    }
    setState(() {
      _progressPercent = answeredCount / _questions.length;
    });
  }

  void _handleSingleSelect(int pageIndex, int answerIndex) {
    setState(() {
      _selectedIndexes[pageIndex] = answerIndex;
    });
    _updateProgress();
  }

  void _handleMultiSelect(int answerIndex) {
    setState(() {
      _multiSelected[answerIndex] = !_multiSelected[answerIndex];
    });
    _updateProgress();
  }

  void _nextPage() {
    if (_currentPage < _questions.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalSteps = _questions.length;
    final displayCurrentStep = _currentPage + 1;
    final displayPercentText = (_progressPercent * 100).round();

    return Scaffold(
      backgroundColor: AppColors.cFAFAFA,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalspace32,
            Padding(
              padding: EdgeInsets.fromLTRB(110.w, 32.h, 110.w, 42.h),
              child: Image.asset(AppImages.gamurs),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$displayCurrentStep of $totalSteps',
                  style: TextFontStyle.txtfontstyle14w400c637381,
                ),
                Text(
                  '$displayPercentText%',
                  style: TextFontStyle.txtfontstyle14w400c637381,
                ),
              ],
            ),
            UIHelper.verticalSpace(10.h),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: _progressPercent),
              duration: const Duration(milliseconds: 500),
              builder: (context, value, child) {
                return LinearPercentIndicator(
                  padding: EdgeInsets.zero,
                  percent: value,
                  lineHeight: 10.h,
                  barRadius: Radius.circular(100.r),
                  backgroundColor: AppColors.cE5E7EB,
                  progressColor: AppColors.primaryColor,
                );
              },
            ),
            UIHelper.verticalspace12,
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: totalSteps,
                onPageChanged: (page) => setState(() => _currentPage = page),
                itemBuilder: (context, pageIndex) {
                  final questionData = _questions[pageIndex];
                  final answersKeys = questionData.keys
                      .where((k) => k.startsWith('ans'))
                      .toList();

                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          questionData['question'] ?? '',
                          style: TextFontStyle.txtfontstyle16w400c3D3B51,
                        ),
                        UIHelper.verticalspace32,
                        ...List.generate(answersKeys.length, (answerIndex) {
                          final answerText =
                              questionData[answersKeys[answerIndex]];
                          final isMultiSelectPage = pageIndex == 2;

                          final isSelected = isMultiSelectPage
                              ? _multiSelected[answerIndex]
                              : _selectedIndexes[pageIndex] == answerIndex;

                          return Padding(
                            padding: EdgeInsets.only(bottom: 16.h),
                            child: CustomSelectUnselectCheckBoxContainer(
                              title: answerText,
                              useCheckbox: isMultiSelectPage,
                              isChecked: isSelected,
                              containerColor: isSelected
                                  ? AppColors.cFFEAEA
                                  : AppColors.cFAFAFA,
                              borderColor: isSelected
                                  ? AppColors.primaryColor
                                  : AppColors.cE5E7EB,
                              selectunselectIcon: isSelected
                                  ? AppIcons.circleSelect
                                  : AppIcons.circle,
                              onTap: () {
                                if (isMultiSelectPage) {
                                  _handleMultiSelect(answerIndex);
                                } else {
                                  _handleSingleSelect(pageIndex, answerIndex);
                                }
                              },
                              onCheckboxChanged: (val) {
                                if (isMultiSelectPage) {
                                  _handleMultiSelect(answerIndex);
                                }
                              },
                            ),
                          );
                        }),
                      ],
                    ),
                  );
                },
              ),
            ),
            CustomButtonprimary(
              svgicon: AppIcons.arrowright,
              title: _currentPage == totalSteps - 1
                  ? 'Submit & Go to Home'
                  : 'Next',
              onTap: () {
                bool isCurrentPageAnswered = (_currentPage == 2)
                    ? _multiSelected.any((e) => e)
                    : _selectedIndexes[_currentPage] != -1;

                if (!isCurrentPageAnswered) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: AppColors.cFFFFFF,
                      content: Text(
                        textAlign: TextAlign.center,
                        'Please select an answer to continue',
                        style: TextFontStyle.txtfontstyle18w500c212B36robotoMono
                            .copyWith(fontSize: 14.sp),
                      ),
                    ),
                  );
                  return;
                }

                if (_currentPage == totalSteps - 1) {
                  NavigationService.navigateTo(Routes.navigationScreen);
                } else {
                  _nextPage();
                }
              },
              buttonColor: AppColors.primaryColor,
              textColor: AppColors.cFFFFFF,
            ),
            UIHelper.verticalSpace(24.h),
          ],
        ),
      ),
    );
  }
}
