import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/features/home/presentation/widget/custom_correct_answer_widget.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CorrectAnswerScreen extends StatefulWidget {
  final String question;
  final String answer;
  final String totalScore;
  final String point;
  final bool isLastQuestion;
  final VoidCallback? onNext;
  final List<String> options;
  final int selectedIndex;

  const CorrectAnswerScreen({
    super.key,
    required this.question,
    required this.answer,
    required this.totalScore,
    required this.point,
    required this.options,
    required this.selectedIndex,
    this.onNext,
    required this.isLastQuestion,
  });

  factory CorrectAnswerScreen.fromArgs(Map<String, dynamic>? args) {
    return CorrectAnswerScreen(
      question: args?['question'] ?? '',
      answer: args?['answer'] ?? '',
      totalScore: args?['totalScore'] ?? '0',
      point: args?['point'] ?? '0',
      options: List<String>.from(args?['options'] ?? []),
      selectedIndex: args?['selectedIndex'] ?? -1,
      onNext: args?['onNext'],
      isLastQuestion: args?['isLastQuestion'] ?? false,
    );
  }

  @override
  State<CorrectAnswerScreen> createState() => _CorrectAnswerScreenState();
}

class _CorrectAnswerScreenState extends State<CorrectAnswerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomCorrectAnswerWidget(
              options: widget.options,
              selectedIndex: widget.selectedIndex,
              question: widget.question,
              answer: widget.answer,
              explanation:
                  'An ECG is the most appropriate initial test for chest pain to quickly assess for acute cardiac events such as myocardial infarction.',
              totalScore: widget.totalScore,
              point: widget.point,
              button: CustomButtonprimary(
                title: widget.isLastQuestion
                    ? 'Complete Quest'
                    : 'Next Question',
                onTap: () {
                  NavigationService.goBack;
                  if (widget.onNext != null) widget.onNext!();
                },
                buttonColor: AppColors.primaryColor,
                textColor: AppColors.cF9FAFB,
                svgicon: AppIcons.arrowright,
              ),
            ),

            UIHelper.verticalSpace(60.h),
          ],
        ),
      ),
    );
  }
}
