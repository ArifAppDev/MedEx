import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_appbar.dart';
import 'package:med_ex/common_widgets/custom_dropdown_container.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/features/settings/presentation/widget/custom_personal_information_widget.dart';
import 'package:med_ex/helpers/navigation_service.dart';
import 'package:med_ex/helpers/ui_helpers.dart';
import 'package:med_ex/provider/dropdown_provider.dart';
import 'package:provider/provider.dart';

class PersonalInformationScreen extends StatefulWidget {
  const PersonalInformationScreen({super.key});

  @override
  State<PersonalInformationScreen> createState() =>
      _PersonalInformationScreenState();
}

class _PersonalInformationScreenState extends State<PersonalInformationScreen> {
  TextEditingController fullnameController = TextEditingController();
  TextEditingController emailConroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        onTap: () {
          NavigationService.goBack;
        },
        title: 'Personal Information',
        svgimg: AppIcons.arrowleft,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),

        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            UIHelper.verticalSpace(40.h),
            CustomPersonalInformationWidget(
              fullnameController: fullnameController,
              emailConroller: emailConroller,

              onTapCancel: () {},
              onTapsaveChanges: () {
                NavigationService.goBack;
              },

              dropdown: CustomDropdownContainer(
                dropdownwidget: Consumer<DropdownProviders>(
                  builder: (context, provider, child) {
                    return DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        dropdownColor: AppColors.cFAFAFA,
                        hint: Text(
                          'Choose your program',
                          style: TextFontStyle.txtfontstyle16w400cC4CDD5,
                        ),
                        borderRadius: BorderRadius.circular(8.r),
                        value: provider.selectResidencyProgramValue,
                        icon: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.c919EAB,
                        ),
                        style: TextFontStyle.txtfontstyle16w500c212B36,
                        items: provider.programList.map((item) {
                          return DropdownMenuItem<String>(
                            value: item,
                            child: Text(
                              item,
                              style: TextFontStyle.txtfontstyle16w500c212B36,
                            ),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            provider.updateResidencyProgramValue(newValue);
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
