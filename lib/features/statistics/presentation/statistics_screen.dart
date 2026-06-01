import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_statistics_card.dart';
import 'package:med_ex/constants/app_list.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/features/statistics/presentation/widget/custom_statics_app_bar.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  String? statisticsvalue = 'Daily';

  void updateStatisticsValue(String? newValue) {
    setState(() {
      statisticsvalue = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomStatisticsAppBar(),
      backgroundColor: AppColors.cFAFAFA,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalspace24,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: AppList().overviewCarditems.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 16.h,
                    childAspectRatio: 0.85,
                  ),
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
                        FlSpot(4, 10),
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
                    return CustomlStaticsCard(
                      title: item['title'],
                      pointPercenticePercentile:
                          item['pointpercenticePercentile'],
                      containerColor: item['color'],
                      icon: item['icon'],
                      percenticeText: item['percenticetxt'],
                      textColor: item['textcolor'],
                      chartColor: chartColor,
                      chartSpots: dummySpots,
                    );
                  },
                ),
              ),
              UIHelper.verticalspace24,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppColors.cFFFFFF,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Questions Completed',
                              style: TextFontStyle
                                  .txtfontstyle11w400c0F2A3CatkinsonHyperlegible,
                            ),
                          ),
                          Flexible(
                            child: Padding(
                              padding: EdgeInsets.only(left: 40.w),
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: AppColors.c8DEF3E8,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(8.r),
                                  color: AppColors.cFFFFFF,
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    isExpanded: true,
                                    dropdownColor: AppColors.cFAFAFA,
                                    value: statisticsvalue,
                                    icon: SvgPicture.asset(
                                      AppIcons.arrowdownGrey,
                                    ),
                                    items: AppList().statistics.map((item) {
                                      return DropdownMenuItem<String>(
                                        value: item,
                                        child: Center(
                                          child: Text(
                                            item,
                                            style: TextFontStyle
                                                .txtfontstyle16w500c212B36,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: updateStatisticsValue,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      UIHelper.verticalspace24,
                      SizedBox(
                        height: 220.h,
                        child: statisticsvalue == 'Weekly'
                            ? _buildWeeklyBarChart()
                            : _buildDailyLineChart(),
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpace(120.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDailyLineChart() {
    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 5,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 1,
          checkToShowHorizontalLine: (value) => true,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.grey.withAlpha(80),
            strokeWidth: 1,
            dashArray: [8, 8],
          ),
        ),
        titlesData: _getChartTitles(isBar: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: const [
              FlSpot(0, 0),
              FlSpot(1, 2),
              FlSpot(2, 1.8),
              FlSpot(3, 3.2),
              FlSpot(4, 0.5),
              FlSpot(5, 4),
            ],
            isCurved: true,
            color: AppColors.primaryColor,
            barWidth: 4,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyBarChart() {
    return BarChart(
      BarChartData(
        minY: 0,
        maxY: 50,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 10,
          checkToShowHorizontalLine: (value) => true,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.grey.withAlpha(80),
            strokeWidth: 1,
            dashArray: [5, 5],
          ),
        ),
        titlesData: _getChartTitles(isBar: true),
        borderData: FlBorderData(show: false),
        barGroups: [
          _barGroup(0, 20),
          _barGroup(1, 38),
          _barGroup(2, 10),
          _barGroup(3, 10),
          _barGroup(4, 20),
          _barGroup(5, 50),
          _barGroup(6, 40),
        ],
      ),
    );
  }

  BarChartGroupData _barGroup(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: AppColors.primaryColor,
          width: 12.w,
          borderRadius: BorderRadius.circular(4.r),
        ),
      ],
    );
  }

  FlTitlesData _getChartTitles({required bool isBar}) {
    return FlTitlesData(
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 28.w,
          interval: isBar ? 10 : 1,
          getTitlesWidget: (value, meta) {
            return SideTitleWidget(
              meta: meta,
              space: 10.w,
              child: Text(
                value.toInt().toString(),
                style: TextFontStyle.txtfontstyle12w400c637381,
              ),
            );
          },
        ),
      ),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          getTitlesWidget: (value, meta) {
            if (isBar) {
              const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
              if (value >= 0 && value < days.length) {
                return SideTitleWidget(
                  meta: meta,
                  space: 8.h,
                  child: Text(
                    days[value.toInt()],
                    style: TextFontStyle.txtfontstyle12w400c637381,
                  ),
                );
              }
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
