import 'package:flutter/material.dart';

import '../utils/CustomColors.dart';
import '../utils/dimens.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */
class ButtonWidget extends StatelessWidget {
  const ButtonWidget(
      {super.key,
      this.btnText,
      this.onTap,
      this.loading = false,
      this.buttonColor,
      this.borderColor,
      this.textColor,
      this.height,
      this.fontWeight,
      this.fontSize,
      this.width,
      this.textStyle,
      this.radius,
      this.textScaleFactor = false,
      this.leadingIcon,
      this.trailingIcon,
      this.gradient,
      this.leadingIconAlignment,
      this.isDisabled = false,
      this.leftPadding,
      this.rightPadding});

  final String? btnText;
  final Function()? onTap;
  final Color? buttonColor;
  final double? radius;
  final double? height;
  final Color? borderColor;
  final double? width;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final bool textScaleFactor;
  final bool loading;
  final TextStyle? textStyle;
  final String? leadingIcon;
  final String? trailingIcon;
  final Gradient? gradient;
  final AlignmentGeometry? leadingIconAlignment;
  final bool? isDisabled;
  final double? leftPadding;
  final double? rightPadding;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDisabled == false ? onTap : null,
      child: Padding(
          padding:
              EdgeInsets.only(left: leftPadding ?? 0, right: rightPadding ?? 0),
          child: Container(
              height: height ?? Dimens.d50,
              width: width ?? MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  color: buttonColor ?? CustomColors.primaryColor,
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(Dimens.d30),
                  border: Border.all(
                      color: borderColor ?? CustomColors.primaryColor)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (loading)
                    SizedBox(
                        height: Dimens.d20,
                        width: Dimens.d20,
                        child: CircularProgressIndicator(
                            color: CustomColors.white, strokeWidth: Dimens.d2)),
                  if (loading)
                    SizedBox(
                      width: Dimens.d10,
                    ),
                  Center(
                    child: Text(
                      btnText ?? '',
                      style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'Poppins',
                          fontSize: Dimens.d16,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ))),
    );
  }
}
