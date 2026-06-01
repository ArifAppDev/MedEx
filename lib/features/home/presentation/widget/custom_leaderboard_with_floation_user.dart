import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/constants/app_list.dart';
import 'package:med_ex/features/home/presentation/widget/custom_leaderboard_points_card.dart';

class LeaderboardWithFloatingUser extends StatefulWidget {
  const LeaderboardWithFloatingUser({super.key});

  @override
  State<LeaderboardWithFloatingUser> createState() =>
      _LeaderboardWithFloatingUserState();
}

class _LeaderboardWithFloatingUserState
    extends State<LeaderboardWithFloatingUser> {
  final ScrollController _scrollController = ScrollController();
  bool showFloatingUser = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    const cardHeight = 60.0;
    const spacing = 8.0;

    if (_scrollController.offset >= (cardHeight + spacing) * 19 &&
        showFloatingUser) {
      setState(() => showFloatingUser = false);
    } else if (_scrollController.offset < (cardHeight + spacing) * 19 &&
        !showFloatingUser) {
      setState(() => showFloatingUser = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = AppList().leaderboardList;
    final userItem = list.firstWhere((e) => e['postion'] == "20");
    final listWithoutUser = list.where((e) => e['postion'] != "20").toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          height: constraints.maxHeight,
          width: double.infinity,
          child: Stack(
            children: [
              ListView.builder(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                itemCount: listWithoutUser.length + 1,
                itemBuilder: (context, index) {
                  if (index == 19) {
                    return SizedBox(
                      height: 60.h,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 8.h),
                        child: CustomLeaderboardPointsCard(
                          positionNumber: userItem['postion'],
                          name: userItem['name'],
                          pts: userItem['pointnumber'],
                          containerColor: AppColors.cFFF6F6,
                          positiontxtColor: AppColors.primaryColor,
                          positionContainerColor: AppColors.cFFFFFF,
                          borderColor: AppColors.primaryColor,
                          nameColor: AppColors.primaryColor,
                          scoreColor: AppColors.primaryColor,
                          ptsColor: AppColors.primaryColor,
                          positionedfontweight: FontWeight.bold,
                          namefontweight: FontWeight.bold,
                          scorefontweight: FontWeight.bold,
                          ptsfontweight: FontWeight.bold,
                        ),
                      ),
                    );
                  } else {
                    final itemIndex = index > 19 ? index - 1 : index;
                    final item = listWithoutUser[itemIndex];

                    return SizedBox(
                      height: 60.h,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 8.h),
                        child: CustomLeaderboardPointsCard(
                          positionNumber: item['postion'],
                          name: item['name'],
                          pts: item['pointnumber'],
                          containerColor: AppColors.cF9FAFB,
                          positiontxtColor: AppColors.primaryColor,
                          positionContainerColor: AppColors.cFFEAE,
                          borderColor: AppColors.cF9FAFB,
                          nameColor: AppColors.c637381,
                          scoreColor: AppColors.c212B36,
                          ptsColor: AppColors.c637381,
                          positionedfontweight: FontWeight.w400,
                          namefontweight: FontWeight.w400,
                          scorefontweight: FontWeight.w400,
                          ptsfontweight: FontWeight.w400,
                        ),
                      ),
                    );
                  }
                },
              ),
              if (showFloatingUser)
                Positioned(
                  bottom: 8.h,
                  left: 0.w,
                  right: 0.w,
                  child: CustomLeaderboardPointsCard(
                    positionNumber: userItem['postion'],
                    name: userItem['name'],
                    pts: userItem['pointnumber'],
                    containerColor: AppColors.cFFF6F6,
                    positiontxtColor: AppColors.primaryColor,
                    positionContainerColor: AppColors.cFFFFFF,
                    borderColor: AppColors.primaryColor,
                    nameColor: AppColors.primaryColor,
                    scoreColor: AppColors.primaryColor,
                    ptsColor: AppColors.primaryColor,
                    positionedfontweight: FontWeight.bold,
                    namefontweight: FontWeight.bold,
                    scorefontweight: FontWeight.bold,
                    ptsfontweight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
