import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/features/home/presentation/widget/custom_wrong_answer_widget.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class WrongAnswerScreen extends StatefulWidget {
  final String question;
  final String answer;
  final String totalScore;
  final String point;
  final VoidCallback onNext;
  final bool isLastQuestion;
  final List<String> options;
  final int selectedIndex;

  const WrongAnswerScreen({
    super.key,
    required this.question,
    required this.answer,
    required this.totalScore,
    required this.point,
    required this.onNext,
    this.isLastQuestion = false,
    required this.options,
    required this.selectedIndex,
  });

  factory WrongAnswerScreen.fromArgs(Map<String, dynamic>? args) {
    return WrongAnswerScreen(
      question: args?['question'] ?? '',
      answer: args?['answer'] ?? '',
      totalScore: args?['totalScore'] ?? '0',
      point: args?['point'] ?? '0',
      onNext: args?['onNext'] ?? () {},
      isLastQuestion: args?['isLastQuestion'] ?? false,
      options: List<String>.from(args?['options'] ?? []),
      selectedIndex: args?['selectedIndex'] ?? -1,
    );
  }

  @override
  State<WrongAnswerScreen> createState() => _WrongAnswerScreenState();
}

class _WrongAnswerScreenState extends State<WrongAnswerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            CustomWrongAnswerWidget(
              question: widget.question,
              answer: widget.answer,
              options: widget.options,
              selectedIndex: widget.selectedIndex,
              explanation:
                  'An ECG is the most appropriate initial test for chest pain to quickly assess for acute cardiac events such as myocardial infarction.',
              totalScore: widget.totalScore,
              point: widget.point,
              button: CustomButtonprimary(
                title: widget.isLastQuestion
                    ? 'Complete Quest'
                    : 'Next Question',
                onTap: widget.onNext,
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
