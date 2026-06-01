import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_appbar.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/common_widgets/custom_select_unselect_container.dart';
import 'package:med_ex/constants/app_list.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';
import 'package:percent_indicator/percent_indicator.dart';

class TodaysQuestScreen extends StatefulWidget {
  const TodaysQuestScreen({super.key});

  @override
  State<TodaysQuestScreen> createState() => _TodaysQuestScreenState();
}

class _TodaysQuestScreenState extends State<TodaysQuestScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  // Use a single list of integers to store the one selected index per question
  late List<int> selectedIndexes;

  final List<Map<String, dynamic>> questions = AppList().todaysquestlist;

  final int pointsPerQuestion = 200;
  int score = 0;

  // Simplified: Check if the current page has a selection
  bool get isCurrentAnswered => selectedIndexes[currentPage] != -1;

  bool get isLastQuestion => currentPage == questions.length - 1;

  @override
  void initState() {
    super.initState();
    // Initialize all questions as unanswered (-1)
    selectedIndexes = List.filled(questions.length, -1);
  }

  double get progress {
    int answered = selectedIndexes.where((index) => index != -1).length;
    return answered / questions.length;
  }

  void nextQuestion() {
    if (currentPage < questions.length - 1) {
      setState(() {
        currentPage++;
      });
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      int totalPoints = 0;
      for (int i = 0; i < questions.length; i++) {
        final question = questions[i];
        final correctAnsIndex = question['correctedAns'];
        int selectedIndex = selectedIndexes[i];

        if ((selectedIndex + 1) == correctAnsIndex) {
          totalPoints += pointsPerQuestion;
        }
      }

      NavigationService.navigateToWithArgs(Routes.questCompleteScreen, {
        'questions': questions,
        'selectedIndexes': selectedIndexes,
        'totalScore': totalPoints,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalSteps = questions.length;
    return Scaffold(
      appBar: CustomAppbar(
        onTap: () {
          NavigationService.goBack;
        },
        svgimg: currentPage == 0 ? AppIcons.arrowleft : null,
        title: 'Today’s Quest',
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalspace32,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Question ${currentPage + 1} of $totalSteps'),
                Text('Points: $score'),
              ],
            ),
            UIHelper.verticalSpace(10.h),
            LinearPercentIndicator(
              barRadius: Radius.circular(100.r),
              padding: EdgeInsets.zero,
              percent: progress,
              lineHeight: 10.h,
              backgroundColor: AppColors.cE5E7EB,
              progressColor: AppColors.primaryColor,
            ),
            UIHelper.verticalspace12,
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: totalSteps,
                itemBuilder: (context, index) {
                  final questionData = questions[index];
                  final answers = questionData.keys
                      .where((k) => k.startsWith('ans'))
                      .toList();

                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            questionData['question'] ?? '',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          UIHelper.verticalspace32,
                          ...List.generate(answers.length, (answerIndex) {
                            final answerText =
                                questionData[answers[answerIndex]] ?? '';
                            // FIXED: Check against selectedIndexes only
                            final isSelected =
                                selectedIndexes[index] == answerIndex;

                            return Padding(
                              padding: EdgeInsets.only(bottom: 16.h),
                              child: CustomSelectUnselectContainer(
                                selectunselectIcon: isSelected
                                    ? AppIcons.circleSelect
                                    : AppIcons.circle,
                                containerColor: isSelected
                                    ? AppColors.cFFEAEA
                                    : AppColors.cFAFAFA,
                                borderColor: isSelected
                                    ? AppColors.primaryColor
                                    : AppColors.cE5E7EB,
                                title: answerText,
                                onTap: () {
                                  setState(() {
                                    // FIXED: Always set as single selection
                                    selectedIndexes[index] = answerIndex;
                                  });
                                },
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            CustomButtonprimary(
              svgicon: AppIcons.arrowright,
              title: 'Submit Answer',
              onTap: () {
                if (!isCurrentAnswered) return;

                final questionData = questions[currentPage];
                final correctAnsIndex = questionData['correctedAns'];

                // FIXED: Use selectedIndexes for all pages
                int selectedIndex = selectedIndexes[currentPage];

                final answers = questionData.keys
                    .where((k) => k.startsWith('ans'))
                    .toList();

                final correctAnswerText =
                    questionData['ans$correctAnsIndex'] ?? '';

                final isCorrect = (selectedIndex + 1) == correctAnsIndex;
                final earnedPoints = isCorrect ? pointsPerQuestion : 0;

                if (isCorrect) {
                  setState(() {
                    score += earnedPoints;
                  });

                  NavigationService.navigateToWithArgs(
                    Routes.correctAnswerScreen,
                    {
                      'question': questionData['question'],
                      'answer': questionData['ans$correctAnsIndex'],
                      'options': answers
                          .map((k) => questionData[k].toString())
                          .toList(),
                      'selectedIndex': selectedIndex,
                      'totalScore': score.toString(),
                      'point': earnedPoints.toString(),
                      'onNext': () => nextQuestion(),
                      'isLastQuestion': currentPage == questions.length - 1,
                    },
                  );
                } else {
                  NavigationService.navigateToWithArgs(
                    Routes.wrongAnswerScreen,
                    {
                      'question': questionData['question'],
                      'answer': correctAnswerText,
                      'options': answers
                          .map((k) => questionData[k].toString())
                          .toList(),
                      'selectedIndex': selectedIndex,
                      'totalScore': score.toString(),
                      'point': earnedPoints.toString(),
                      'onNext': () {
                        NavigationService.goBack;
                        nextQuestion();
                      },
                      'isLastQuestion': currentPage == questions.length - 1,
                    },
                  );
                }
              },
              buttonColor: isCurrentAnswered
                  ? AppColors.primaryColor
                  : AppColors.cC4CDD5,
              textColor: AppColors.cF4F6F8,
            ),
            UIHelper.verticalspace32,
          ],
        ),
      ),
    );
  }
}
