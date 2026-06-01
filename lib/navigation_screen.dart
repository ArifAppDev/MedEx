import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/features/daily_quest/presentation/quest_screen.dart';
import 'package:med_ex/features/home/presentation/home_screen.dart';
import 'package:med_ex/features/leaderboard/presentation/leaderboard_screen.dart';
import 'package:med_ex/features/settings/presentation/settings_screen.dart';
import 'package:med_ex/features/statistics/presentation/statistics_screen.dart';
import 'package:med_ex/helpers/helper_methods.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class NavigationScreen extends StatefulWidget {
  final int? pageNum;

  const NavigationScreen({super.key, this.pageNum});

  @override
  // ignore: library_private_types_in_public_api
  _NavigationScreenState createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const QuestScreen(),
    const LeaderboardScreen(),
    const StatisticsScreen(),
    const SettingsScreen(),
  ];
  @override
  void initState() {
    super.initState();
    _currentIndex = widget.pageNum ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        showMaterialDialog(context);
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          body: _screens[_currentIndex],
          extendBody: true,
          bottomNavigationBar: Container(
            height: 80.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: AppColors.cFFFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.teal.shade100,
                  blurRadius: 0,
                  spreadRadius: 0,
                  blurStyle: BlurStyle.outer,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: _buildNavItem(
                    0,
                    _currentIndex == 0
                        ? AppIcons.homefilled
                        : AppIcons.homeUnfilled,
                    'Home',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    1,
                    _currentIndex == 1
                        ? AppIcons.questfilled
                        : AppIcons.questunfilled,
                    'Quest',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    2,
                    _currentIndex == 2
                        ? AppIcons.leaderboardfilled
                        : AppIcons.leaderboardunfilled,
                    'Leaderboard',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    3,
                    _currentIndex == 3
                        ? AppIcons.statisticsfilled
                        : AppIcons.statisticsunfilled,
                    'Statistics',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    4,
                    _currentIndex == 4
                        ? AppIcons.settingsfilled
                        : AppIcons.settingsunfilled,
                    'Settings',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String iconPath, String title) {
    final isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              iconPath,
              colorFilter: ColorFilter.mode(
                isSelected ? AppColors.primaryColor : AppColors.c212B36,
                BlendMode.srcIn,
              ),
              width: 24.w,
              height: 24.h,
            ),
            UIHelper.verticalSpace(4.h),
            Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              title,
              style: TextFontStyle.txtfontstyle12w400c637381.copyWith(
                color: isSelected ? AppColors.primaryColor : AppColors.c212B36,
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
