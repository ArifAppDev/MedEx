import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/constants/text_font_style.dart';


class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?)? validator;
  final bool isPassword;
  final String? suffixIcon;
  final String? prefixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? inputAction;
  final bool readOnly;
  final VoidCallback? onTap;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final double? borderRadius;
  final Color? borderColor;
  final Color? fillColor;
  final int? maxlines;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged; // <-- 1. Added onChanged property

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.validator,
    this.isPassword = false,
    this.keyboardType,
    this.suffixIcon,
    this.readOnly = false,
    this.onTap,
    this.prefixIcon,
    this.inputAction,
    this.hintStyle,
    this.borderRadius,
    this.borderColor,
    this.fillColor,
    this.maxlines,
    this.style,
    this.onSubmitted,
    this.onChanged,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: widget.isPassword ? 1 : (widget.maxlines ?? 1),
      controller: widget.controller,
      obscureText: _obscureText,
      onChanged: widget.onChanged,
      cursorColor: AppColors.c000000,
      cursorRadius: Radius.circular(8.r),
      keyboardType: widget.keyboardType,
      textInputAction: widget.inputAction,
      style: widget.style ?? TextFontStyle.txtfontstyle16w400c212B36,
      decoration: InputDecoration(
        fillColor: widget.fillColor ?? AppColors.cFFFFFF,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 50.r),
          borderSide: BorderSide(color: AppColors.cDFE3E8, width: 1.w),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 50.r),
          borderSide: BorderSide(color: AppColors.cDFE3E8, width: 1.w),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 50.r),
          borderSide: BorderSide(
            color: widget.borderColor ?? AppColors.cDFE3E8,
            width: 1.w,
          ),
        ),
        hintText: widget.hintText,
        hintStyle: widget.hintStyle ?? TextFontStyle.txtfontstyle16w400cC4CDD5,
        suffixIcon: widget.isPassword
            ? GestureDetector(
                onTap: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                child: Icon(
                  _obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.c919EAB,
                ),
              )
            : (widget.suffixIcon != null
                  ? Padding(
                      padding: EdgeInsets.all(12.r),
                      child: SvgPicture.asset(
                        widget.suffixIcon!,
                        height: 24.h,
                        width: 24.w,
                      ),
                    )
                  : null),
        prefixIcon: widget.prefixIcon != null
            ? Padding(
                padding: EdgeInsets.all(12.r),
                child: SvgPicture.asset(
                  widget.prefixIcon!,
                  height: 20.h,
                  width: 20.w,

                  colorFilter: ColorFilter.mode(
                    AppColors.c919EAB,
                    BlendMode.srcIn,
                  ),
                ),
              )
            : null,
        contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 15.h),
      ),
      validator: widget.validator,
      readOnly: widget.readOnly,
      onTap: widget.onTap,
      onFieldSubmitted: widget.onSubmitted,
    );
  }
}

// import 'package:elinabell_app/constants/text_font_style.dart';
// import 'package:elinabell_app/gen/colors.gen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';

// class CustomTextField extends StatefulWidget {
//   const CustomTextField({
//     super.key,
//     required this.controller,
//     this.onChanged,
//     this.prefixIcon,
//     this.prefixIconColor,
//     this.hintText,
//     this.validator,
//     this.fillColor,
//     this.isRead = false,
//     this.cursorColor,
//     this.hintStyle,
//     this.suffixIcon,
//     this.onTap,
//     this.width,
//     this.height,
//     this.iconSize,
//     this.style,
//     this.isPassword = false,
//     this.borderRadius,
//     this.borderColor
//   });

//   final TextEditingController controller;
//   final Function(String)? onChanged;
//   final Widget? prefixIcon;
//   final Color? prefixIconColor;
//   final String? hintText;
//   final String? Function(String?)? validator;
//   final Color? fillColor;
//   final Color? cursorColor;
//   final Color? borderColor;
//   final bool isRead;
//   final TextStyle? hintStyle;
//   final String? suffixIcon;
//   final double? width;
//   final double? height;
//   final double? iconSize;
//   final TextStyle? style;
//   final bool isPassword;
//   final double? borderRadius;
//   final void Function()? onTap;

//   @override
//   State<CustomTextField> createState() => _CustomTextFieldState();
// }

// class _CustomTextFieldState extends State<CustomTextField> {
//   late bool _obscureText;

//   @override
//   void initState() {
//     super.initState();
//     _obscureText = widget.isPassword;
//   }
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: widget.height,
//       child: TextFormField(
//         validator: widget.validator,
//         readOnly: widget.isRead,
//         onTap: widget.onTap,
//         style: widget.style ??
//             TextFontStyle.text14cA2A2A2w600OpenSans
//                 .copyWith(fontSize: 17.sp, fontWeight: FontWeight.w400),
//         onChanged: widget.onChanged,
//         controller: widget.controller,
//         cursorColor: widget.cursorColor ?? Colors.yellow,
//         decoration: InputDecoration(
//             fillColor: widget.fillColor,
//             filled: true,
//              suffixIcon: widget.isPassword
//               ? GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       _obscureText = !_obscureText;
//                     });
//                   },
//                   child: Icon(
//                     _obscureText ? Icons.visibility_off : Icons.visibility,
//                     color: AppColors.cAFB8C0,
//                   ),
//                 )
//               : (widget.suffixIcon != null
//                   ? Padding(
//                       padding: EdgeInsets.all(12.r),
//                       child: SvgPicture.asset(
//                         widget.suffixIcon!,
//                         height: 24.h,
//                         width: 24.w,
//                       ),
//                     )
//                   : null),
//             prefixIcon: widget.prefixIcon,
//             hintText: widget.hintText,
//             hintStyle: widget.hintStyle ??
//                 TextFontStyle.text14cA2A2A2w600OpenSans
//                     .copyWith(fontSize: 17.sp, fontWeight: FontWeight.w400),
//             border:  OutlineInputBorder(
//               borderSide: BorderSide(
//                 color: widget.borderColor ?? AppColors.cffffff
//               ),
//               borderRadius: BorderRadius.circular( widget.borderRadius ?? 50.r)
//             )),
//       ),
//     );
//   }
// }
