import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/features/home/presentation/widget/custom_leaderboard_with_floation_user.dart';
import 'package:med_ex/features/leaderboard/presentation/widget/custom_leaderboard_app_bar.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomLeadearBoardAppBar(),
      backgroundColor: AppColors.cFAFAFA,
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            UIHelper.verticalSpace(24.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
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

                child: TabBar(
                  indicator: BoxDecoration(
                    color: AppColors.cFFEAEA,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  labelColor: AppColors.primaryColor,
                  unselectedLabelColor: AppColors.c637381,
                  tabs: const [
                    Tab(text: 'National'),
                    Tab(text: 'My Program'),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 100.h),
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.only(top: 20.h),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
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
                        child: SizedBox(
                          height: 420.h,
                          child: TabBarView(
                            children: [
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
                                        unselectedLabelColor: AppColors.c637381,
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
                                        unselectedLabelColor: AppColors.c637381,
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
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 100.h),
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.only(top: 20.h),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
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
                        child: SizedBox(
                          height: 420.h,
                          child: TabBarView(
                            children: [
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
                                        unselectedLabelColor: AppColors.c637381,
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
                                        unselectedLabelColor: AppColors.c637381,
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
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
