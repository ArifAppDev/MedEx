import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_text_field.dart';
import 'package:med_ex/constants/app_list.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/features/daily_quest/presentation/widget/custom_All_drpdown_container.dart';
import 'package:med_ex/features/daily_quest/presentation/widget/custom_daily_quest_card.dart';
import 'package:med_ex/features/daily_quest/presentation/widget/custom_question_review_card.dart';
import 'package:med_ex/features/daily_quest/presentation/widget/custom_question_review_widget.dart';
import 'package:med_ex/features/daily_quest/presentation/widget/custom_topics_button.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class QuestScreen extends StatefulWidget {
  const QuestScreen({super.key});

  @override
  State<QuestScreen> createState() => _QuestScreenState();
}

class _QuestScreenState extends State<QuestScreen> {
  TextEditingController searchquestionController = TextEditingController();
  TextEditingController questionController = TextEditingController();
  TextEditingController selectTopicsController = TextEditingController();

  bool includeCorrectAns = true;

  void toggleIncludeCorrectAns() {
    setState(() {
      includeCorrectAns = !includeCorrectAns;
    });
  }

  String? catagoryValue;
  void updaAlldropdownCatagoryValue(String? newValue) {
    setState(() {
      catagoryValue = newValue;
    });
  }

  List<String> selectedTopics = [];
  List<String> filteredSuggestions = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFAFAFA,
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            UIHelper.verticalSpace(80.h),
            CustomDailyQuestCard(
              question: '5',
              eststarttime: '5',
              estendTime: '10',
              maxpoint: '220',
              onTapLetStartQuest: () {
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (context) {
                    return StatefulBuilder(
                      builder: (context, dialogSetState) {
                        return Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 20.h,
                            ),
                            child: SingleChildScrollView(
                              physics: BouncingScrollPhysics(),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Generate Custom Quiz',
                                        style: TextFontStyle
                                            .txtfontstyle16w500c454F5BrobotoMono,
                                      ),
                                      UIHelper.verticalSpace(4.h),
                                      Text(
                                        'Create a personalized quiz from your question bank',
                                        style: TextFontStyle
                                            .txtfontstyle12w400c637381inter,
                                      ),
                                      UIHelper.verticalspace24,
                                      Text(
                                        'Number of Questions',
                                        style: TextFontStyle
                                            .txtfontstyle14w500c454F5BrobotoMono,
                                      ),

                                      UIHelper.verticalspace16,

                                      CustomTextField(
                                        controller: questionController,
                                        hintText: 'Enter',
                                        fillColor: AppColors.cFFFFFF,
                                        borderColor: AppColors.c919EAB,
                                        borderRadius: 12.r,
                                        inputAction: TextInputAction.done,
                                      ),

                                      UIHelper.verticalspace24,
                                      Text(
                                        'Select Topics',
                                        style: TextFontStyle
                                            .txtfontstyle14w500c454F5BrobotoMono,
                                      ),
                                      UIHelper.verticalspace12,
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 12.w,
                                          vertical: 8.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.cF5F6F7,
                                          borderRadius: BorderRadius.circular(
                                            16.r,
                                          ),
                                          border: Border.all(
                                            color: AppColors.cF5F5F5,
                                          ),
                                        ),
                                        child: Wrap(
                                          spacing: 8.w,
                                          runSpacing: 8.h,
                                          children: [
                                            ...selectedTopics.map((topic) {
                                              return CustomTopicsButton(
                                                title: topic,
                                                onTapcross: () {
                                                  dialogSetState(() {
                                                    selectedTopics.remove(
                                                      topic,
                                                    );
                                                  });
                                                },
                                              );
                                            }).toList(),

                                            SizedBox(
                                              width: MediaQuery.of(
                                                context,
                                              ).size.width,
                                              child: TextFormField(
                                                controller:
                                                    selectTopicsController,
                                                decoration: InputDecoration(
                                                  hintText: 'Search topics...',
                                                  border: InputBorder.none,
                                                  isDense: true,
                                                ),
                                                onChanged: (value) {
                                                  dialogSetState(() {
                                                    if (value.isEmpty) {
                                                      filteredSuggestions = [];
                                                    } else {
                                                      filteredSuggestions = AppList()
                                                          .selectopics
                                                          .where(
                                                            (topic) =>
                                                                topic
                                                                    .toLowerCase()
                                                                    .contains(
                                                                      value
                                                                          .toLowerCase(),
                                                                    ) &&
                                                                !selectedTopics
                                                                    .contains(
                                                                      topic,
                                                                    ),
                                                          )
                                                          .toList();
                                                    }
                                                  });
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      if (filteredSuggestions.isNotEmpty)
                                        Container(
                                          margin: EdgeInsets.only(top: 4.h),
                                          constraints: BoxConstraints(
                                            maxHeight: 150.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              8.r,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black12,
                                                blurRadius: 4,
                                              ),
                                            ],
                                          ),
                                          child: ListView.builder(
                                            shrinkWrap: true,
                                            itemCount:
                                                filteredSuggestions.length,
                                            itemBuilder: (context, index) {
                                              final suggestion =
                                                  filteredSuggestions[index];
                                              return ListTile(
                                                title: Text(suggestion),
                                                onTap: () {
                                                  dialogSetState(() {
                                                    selectedTopics.add(
                                                      suggestion,
                                                    );
                                                    filteredSuggestions = [];
                                                    selectTopicsController
                                                        .clear();
                                                  });
                                                },
                                              );
                                            },
                                          ),
                                        ),

                                      UIHelper.verticalspace12,

                                      Row(
                                        children: [
                                          Switch(
                                            value: includeCorrectAns,
                                            inactiveTrackColor:
                                                AppColors.c919EAB,
                                            activeTrackColor: AppColors.cE5E7EB,
                                            thumbColor: WidgetStatePropertyAll(
                                              AppColors.primaryColor,
                                            ),
                                            onChanged: (value) {
                                              dialogSetState(() {
                                                includeCorrectAns = value;
                                              });
                                            },
                                          ),

                                          Expanded(
                                            child: Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              'Include incorrect answers only',
                                              style: TextFontStyle
                                                  .txtfontstyle11w400c454F5BrobotoMono,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
            UIHelper.verticalspace24,
            CustomQuestionReviewWidget(
              dropdownText: 'All',
              searchquestionController: searchquestionController,
              listgenerate: Column(
                children: List.generate(
                  AppList().questionreviewCarditems.length,
                  (index) {
                    final item = AppList().questionreviewCarditems[index];
                    return CustomQuestionReviewCard(
                      question: item['question'],
                      catagory: item['catagory'],
                      yourAnswer: item['yourAns'],
                      correctAnswer: item['correctAns'],
                    );
                  },
                ),
              ),
              generateQuiz: () {
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (context) {
                    return StatefulBuilder(
                      builder: (context, dialogSetState) {
                        return Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 20.h,
                            ),
                            child: SingleChildScrollView(
                              physics: BouncingScrollPhysics(),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Generate Custom Quiz',
                                        style: TextFontStyle
                                            .txtfontstyle16w500c454F5BrobotoMono,
                                      ),
                                      UIHelper.verticalSpace(4.h),
                                      Text(
                                        'Create a personalized quiz from your question bank',
                                        style: TextFontStyle
                                            .txtfontstyle12w400c637381inter,
                                      ),
                                      UIHelper.verticalspace24,
                                      Text(
                                        'Number of Questions',
                                        style: TextFontStyle
                                            .txtfontstyle14w500c454F5BrobotoMono,
                                      ),

                                      UIHelper.verticalspace16,

                                      CustomTextField(
                                        controller: questionController,
                                        hintText: 'Enter',
                                        fillColor: AppColors.cFFFFFF,
                                        borderColor: AppColors.c919EAB,
                                        borderRadius: 12.r,
                                        inputAction: TextInputAction.done,
                                      ),

                                      UIHelper.verticalspace24,
                                      Text(
                                        'Select Topics',
                                        style: TextFontStyle
                                            .txtfontstyle14w500c454F5BrobotoMono,
                                      ),
                                      UIHelper.verticalspace12,
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 12.w,
                                          vertical: 8.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.cF5F6F7,
                                          borderRadius: BorderRadius.circular(
                                            16.r,
                                          ),
                                          border: Border.all(
                                            color: AppColors.cF5F5F5,
                                          ),
                                        ),
                                        child: Wrap(
                                          spacing: 8.w,
                                          runSpacing: 8.h,
                                          children: [
                                            ...selectedTopics.map((topic) {
                                              return CustomTopicsButton(
                                                title: topic,
                                                onTapcross: () {
                                                  dialogSetState(() {
                                                    selectedTopics.remove(
                                                      topic,
                                                    );
                                                  });
                                                },
                                              );
                                            }).toList(),

                                            SizedBox(
                                              width: MediaQuery.of(
                                                context,
                                              ).size.width,
                                              child: TextFormField(
                                                controller:
                                                    selectTopicsController,
                                                decoration: InputDecoration(
                                                  hintText: 'Search topics...',
                                                  border: InputBorder.none,
                                                  isDense: true,
                                                ),
                                                onChanged: (value) {
                                                  dialogSetState(() {
                                                    if (value.isEmpty) {
                                                      filteredSuggestions = [];
                                                    } else {
                                                      filteredSuggestions = AppList()
                                                          .selectopics
                                                          .where(
                                                            (topic) =>
                                                                topic
                                                                    .toLowerCase()
                                                                    .contains(
                                                                      value
                                                                          .toLowerCase(),
                                                                    ) &&
                                                                !selectedTopics
                                                                    .contains(
                                                                      topic,
                                                                    ),
                                                          )
                                                          .toList();
                                                    }
                                                  });
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      if (filteredSuggestions.isNotEmpty)
                                        Container(
                                          margin: EdgeInsets.only(top: 4.h),
                                          constraints: BoxConstraints(
                                            maxHeight: 150.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              8.r,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black12,
                                                blurRadius: 4,
                                              ),
                                            ],
                                          ),
                                          child: ListView.builder(
                                            shrinkWrap: true,
                                            itemCount:
                                                filteredSuggestions.length,
                                            itemBuilder: (context, index) {
                                              final suggestion =
                                                  filteredSuggestions[index];
                                              return ListTile(
                                                title: Text(suggestion),
                                                onTap: () {
                                                  dialogSetState(() {
                                                    selectedTopics.add(
                                                      suggestion,
                                                    );
                                                    filteredSuggestions = [];
                                                    selectTopicsController
                                                        .clear();
                                                  });
                                                },
                                              );
                                            },
                                          ),
                                        ),

                                      UIHelper.verticalspace12,

                                      Row(
                                        children: [
                                          Switch(
                                            value: includeCorrectAns,
                                            inactiveTrackColor:
                                                AppColors.c919EAB,
                                            activeTrackColor: AppColors.cE5E7EB,
                                            thumbColor: WidgetStatePropertyAll(
                                              AppColors.primaryColor,
                                            ),
                                            onChanged: (value) {
                                              dialogSetState(() {
                                                includeCorrectAns = value;
                                              });
                                            },
                                          ),

                                          Expanded(
                                            child: Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              'Include incorrect answers only',
                                              style: TextFontStyle
                                                  .txtfontstyle11w400c454F5BrobotoMono,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
              dropdownwidget: CustomAllDrpdownContainer(
                dropdownwidget: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: AppColors.cFFFFFF,
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.menu),
                      SizedBox(width: 6.w),
                      Flexible(
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            dropdownColor: AppColors.cFFFFFF,
                            hint: Text(
                              'All',
                              style: TextFontStyle
                                  .txtfontstyle14w500c3D3B51atkinsonHyperlegible,
                            ),
                            borderRadius: BorderRadius.circular(8.r),
                            value: catagoryValue,
                            icon: SvgPicture.asset(AppIcons.arrowdownGrey),
                            style: TextFontStyle
                                .txtfontstyle14w500c3D3B51atkinsonHyperlegible,
                            items: AppList.questionReviewitems.map((item) {
                              return DropdownMenuItem<String>(
                                value: item,
                                child: Text(
                                  item,
                                  style: TextFontStyle
                                      .txtfontstyle14w500c3D3B51atkinsonHyperlegible,
                                ),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                updaAlldropdownCatagoryValue(newValue);
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            UIHelper.verticalSpace(120.h),
          ],
        ),
      ),
    );
  }
}
