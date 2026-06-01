import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomLeaderboardPointsCard extends StatelessWidget {
  const CustomLeaderboardPointsCard({
    super.key,
    required this.positionContainerColor,
    required this.positionNumber,
    required this.name,
    required this.pts,
    required this.borderColor,
    required this.nameColor,
    required this.scoreColor,
    required this.positionedfontweight,
    required this.namefontweight,
    required this.scorefontweight,
    required this.ptsColor,
    required this.ptsfontweight,
    required this.positiontxtColor,
    required this.containerColor,
  });

  final Color positionContainerColor;
  final String positionNumber;
  final String name;
  final String pts;
  final Color borderColor;
  final Color nameColor;
  final Color scoreColor;
  final FontWeight positionedfontweight;
  final FontWeight namefontweight;
  final FontWeight scorefontweight;
  final Color ptsColor;
  final FontWeight ptsfontweight;
  final Color positiontxtColor;
  final Color containerColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: containerColor,
        border: Border.all(color: borderColor, width: 1.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 8.sp, vertical: 6.sp),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(8.sp),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: positionContainerColor,
                ),
                child: Text(
                  positionNumber,
                  style: TextFontStyle
                      .txtfontstyle14w400primaryColoratkinsonHyperlegible
                      .copyWith(
                        fontWeight: positionedfontweight,
                        color: positiontxtColor,
                      ),
                ),
              ),
              UIHelper.horizontalspace16,
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextFontStyle
                    .txtfontstyle16w400c637381atkinsonHyperlegible
                    .copyWith(color: nameColor, fontWeight: namefontweight),
              ),
            ],
          ),
          RichText(
            text: TextSpan(
              style: DefaultTextStyle.of(context).style,
              children: <TextSpan>[
                TextSpan(
                  text: pts,
                  style: TextFontStyle
                      .txtfontstyle16w400c212B36atkinsonHyperlegible
                      .copyWith(color: scoreColor, fontWeight: scorefontweight),
                ),
                TextSpan(
                  text: ' pts',
                  style: TextFontStyle
                      .txtfontstyle16w400c637381atkinsonHyperlegible
                      .copyWith(color: ptsColor, fontWeight: ptsfontweight),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
