import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/common_widgets/custom_statistics_card.dart';
import 'package:med_ex/constants/app_list.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/features/home/presentation/widget/custom_home_app_bar.dart';
import 'package:med_ex/features/home/presentation/widget/custom_leaderboard_with_floation_user.dart';
import 'package:med_ex/features/home/presentation/widget/custom_overview_text.dart';
import 'package:med_ex/features/home/presentation/widget/custom_quest_card.dart';
import 'package:med_ex/features/home/presentation/widget/recent_perfomence_card.dart';
import 'package:med_ex/helpers/all_routes.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFAFAFA,
      appBar: CustomCustomerAppBar(
        imageurl:
            "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlcnxlbnwwfHwwfHx8MA%3D%3D",
        onTapNotification: () {
          NavigationService.navigateTo(Routes.homenotificationScreen);
        },
        userName: "Jane",
        stydyText: "Gamification of Urology Resident Studying.",
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomQuestCard(
              title: 'Todays Quest is Ready!',
              questCompletedText: '0',
              questAllquestion: '5',
              hourText: '13',
              minuteText: '10',
              onTapStartTodayQuest: () {
                NavigationService.navigateTo(Routes.todaysQuestScreen);
              },
            ),
            CustomOverviewText(),
            SizedBox(
              height: 210.h,
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                physics: BouncingScrollPhysics(),
                itemCount: AppList().overviewCarditems.length,
                itemBuilder: (context, index) {
                  final item = AppList().overviewCarditems[index];
                  Color chartColor;
                  List<FlSpot> dummySpots;
                  if (index == 0 || index == 2) {
                    chartColor = AppColors.c0CAF60;
                    dummySpots = [
                      FlSpot(0, 2),
                      FlSpot(1, 0.5),
                      FlSpot(2, 1.2),
                      FlSpot(3, 0.8),
                      FlSpot(4, 3.5),
                      FlSpot(5, 3.2),
                    ];
                  } else {
                    chartColor = AppColors.primaryColor;
                    dummySpots = [
                      FlSpot(0, 2.5),
                      FlSpot(1, 1.8),
                      FlSpot(2, 2.5),
                      FlSpot(3, 0.6),
                      FlSpot(4, 1.5),
                      FlSpot(5, 0.5),
                    ];
                  }
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: CustomlStaticsCard(
                      title: item['title'],
                      pointPercenticePercentile:
                          item['pointpercenticePercentile'],
                      containerColor: item['color'],
                      icon: item['icon'],
                      percenticeText: item['percenticetxt'],
                      textColor: item['textcolor'],
                      chartColor: chartColor,
                      chartSpots: dummySpots,
                    ),
                  );
                },
              ),
            ),
            RecentPerfomenceCard(
              progressday1: 'Today',
              progressday2: 'Yesterday',
              progressday3: '2 days ago',
              correctionqes1: '4',
              correctionqes2: '2',
              correctionqes3: '5',
              totalquesnumber1: '5',
              totalqesnumber2: '5',
              totalqesnumber3: '5',
              progressbar1: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 0.9),
                duration: const Duration(milliseconds: 500),
                builder: (context, value, child) {
                  return LinearPercentIndicator(
                    padding: EdgeInsets.zero,
                    percent: value,
                    lineHeight: 10.h,
                    barRadius: Radius.circular(100.r),
                    backgroundColor: AppColors.cE5E7EB,
                    linearGradient: LinearGradient(
                      colors: [AppColors.primaryColor, AppColors.primaryColor],
                    ),
                  );
                },
              ),
              progressbar2: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 0.6),
                duration: const Duration(milliseconds: 500),
                builder: (context, value, child) {
                  return LinearPercentIndicator(
                    padding: EdgeInsets.zero,
                    percent: value,
                    lineHeight: 10.h,
                    barRadius: Radius.circular(100.r),
                    backgroundColor: AppColors.cE5E7EB,
                    linearGradient: LinearGradient(
                      colors: [AppColors.primaryColor, AppColors.primaryColor],
                    ),
                  );
                },
              ),
              progressbar3: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1.0),
                duration: const Duration(milliseconds: 500),
                builder: (context, value, child) {
                  return LinearPercentIndicator(
                    padding: EdgeInsets.zero,
                    percent: value,
                    lineHeight: 10.h,
                    barRadius: Radius.circular(100.r),
                    backgroundColor: AppColors.cE5E7EB,
                    linearGradient: LinearGradient(
                      colors: [AppColors.primaryColor, AppColors.primaryColor],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                height: 600.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cFFFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x1AE82D2D),
                      blurRadius: 20,
                      spreadRadius: -1,
                      offset: const Offset(0, 0),
                      blurStyle: BlurStyle.outer,
                    ),
                  ],
                ),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Leaderboard',
                          style: TextFontStyle.txtfontstyle18w500c3D3B51,
                        ),
                        GestureDetector(
                          onTap: () {
                            NavigationService.navigateToWithArgs(
                              Routes.navigationScreen,
                              {'pageNum': 2},
                            );
                          },
                          child: Text(
                            'View all',
                            style: TextFontStyle
                                .txtfontstyle14w400primaryColoratkinsonHyperlegible,
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(4.h),
                    Text(
                      'See how you rank against other residents',
                      style: TextFontStyle
                          .txtfontstyle12w400c637381atkinsonHyperlegible,
                    ),
                    UIHelper.verticalSpace(16.h),
                    DefaultTabController(
                      length: 2,
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.cFFFFFF,
                              borderRadius: BorderRadius.circular(8.r),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0x1AE82D2D),
                                  blurRadius: 20,
                                  spreadRadius: -1,
                                  offset: const Offset(0, 0),
                                  blurStyle: BlurStyle.outer,
                                ),
                              ],
                            ),
                            padding: EdgeInsets.all(8.sp),
                            child: const TabBar(
                              indicator: BoxDecoration(
                                color: AppColors.cFFEAEA,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(8),
                                ),
                              ),
                              labelColor: AppColors.primaryColor,
                              unselectedLabelColor: AppColors.c637381,
                              tabs: [
                                Tab(text: 'National'),
                                Tab(text: 'My Program'),
                              ],
                            ),
                          ),
                          UIHelper.verticalSpace(16.h),
                          SizedBox(
                            height: 420.h,
                            child: TabBarView(
                              children: [
                                // ============ individual ===============
                                DefaultTabController(
                                  length: 2,
                                  child: Column(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.cFFFFFF,
                                          borderRadius: BorderRadius.circular(
                                            8.r,
                                          ),
                                        ),
                                        padding: EdgeInsets.all(8.sp),
                                        child: const TabBar(
                                          indicator: BoxDecoration(
                                            color: AppColors.cF4F6F8,
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(8),
                                            ),
                                          ),
                                          labelColor: AppColors.c3D3B51,
                                          unselectedLabelColor:
                                              AppColors.c637381,
                                          tabs: [
                                            Tab(text: 'Individual'),
                                            Tab(text: 'Program'),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 16.h),
                                      Expanded(
                                        child: TabBarView(
                                          children: const [
                                            LeaderboardWithFloatingUser(),
                                            LeaderboardWithFloatingUser(),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                //==================== program ==================
                                DefaultTabController(
                                  length: 2,
                                  child: Column(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.cFFFFFF,
                                          borderRadius: BorderRadius.circular(
                                            8.r,
                                          ),
                                        ),
                                        padding: EdgeInsets.all(8.sp),
                                        child: const TabBar(
                                          indicator: BoxDecoration(
                                            color: AppColors.cF4F6F8,
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(8),
                                            ),
                                          ),
                                          labelColor: AppColors.c3D3B51,
                                          unselectedLabelColor:
                                              AppColors.c637381,
                                          tabs: [
                                            Tab(text: 'Individual'),
                                            Tab(text: 'Program'),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 16.h),
                                      Expanded(
                                        child: TabBarView(
                                          children: const [
                                            LeaderboardWithFloatingUser(),
                                            LeaderboardWithFloatingUser(),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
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
