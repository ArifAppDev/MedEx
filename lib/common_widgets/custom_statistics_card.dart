import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class CustomlStaticsCard extends StatelessWidget {
  const CustomlStaticsCard({
    super.key,
    required this.title,
    required this.pointPercenticePercentile,
    required this.containerColor,
    required this.icon,
    required this.percenticeText,
    required this.textColor,
    required this.chartSpots,
    required this.chartColor,
  });

  final String title;
  final String pointPercenticePercentile;
  final Color containerColor;
  final String icon;
  final String percenticeText;
  final Color textColor;
  final List<FlSpot> chartSpots;
  final Color chartColor;
  FlSpot get _maxSpot => chartSpots.reduce((a, b) => a.y > b.y ? a : b);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.cFFA8A72615Percent,
            blurRadius: 20,
            spreadRadius: -1,
            offset: const Offset(0, 0),
            blurStyle: BlurStyle.outer,
          ),
        ],
        color: Colors.white,
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextFontStyle.txtfontstyle12w400c3D3B51atkinsonHyperlegible,
          ),
          UIHelper.verticalSpace(6.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                pointPercenticePercentile,
                style: TextFontStyle.txtfontstyle24w700c212B36,
                overflow: TextOverflow.ellipsis,
              ),
              UIHelper.horizontalSpace(8.w),
              Container(
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.circular(4.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(icon, width: 12.w, height: 12.h),
                    UIHelper.horizontalSpace(4.w),
                    Text(
                      '$percenticeText%',
                      style: TextFontStyle.txtfontstyle12w400c0CAF60.copyWith(
                        color: textColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(12.h),
          Expanded(
            child: LineChart(
              LineChartData(
                minY: 0,
                maxY: _maxSpot.y * 1.5,
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: chartSpots,
                    isCurved: true,
                    color: chartColor,
                    barWidth: 2,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      checkToShowDot: (spot, data) => spot == _maxSpot,
                      getDotPainter: (spot, p, data, i) => FlDotCirclePainter(
                        radius: 6,
                        color: chartColor,
                        strokeWidth: 0,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          chartColor.withAlpha(40),
                          chartColor.withAlpha(2),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
